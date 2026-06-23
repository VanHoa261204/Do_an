<?php

namespace App\Http\Controllers;

use App\Models\Invoice;
use Illuminate\Support\Str;
use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class InvoiceController extends Controller
{

    //TODO Tạo hóa đơn mới cho đơn hàng
    public function createInvoice($orderId)
    {
        $user = Auth::user();

        // TODO Tìm đơn hàng của chính user đang đăng nhập
        $order = Order::where('id', $orderId)->where('user_id', $user->id)->first();

        if (!$order) {
            return response()->json(['message' => 'Không tìm thấy đơn hàng'], 404);
        }

        // TODO Kiểm tra nếu đơn hàng đã có hóa đơn
        if ($order->invoice) {
            return response()->json([
                'message' => 'Hóa đơn đã tồn tại',
                'invoice' => $order->invoice
            ], 200);
        }

        // TODO Tạo hóa đơn
        $invoice = Invoice::create([
            'order_id' => $order->id,
            'invoice_number' => Str::uuid(),
            'amount' => $order->total_amount,
            'status' => 'unpaid',
        ]);

        return response()->json(['message' => 'Hóa đơn đã được tạo', 'invoice' => $invoice]);
    }


    //TODO Xử lý thanh toán với MOMO
    public function payWithMomo($invoiceId)
    {
        $invoice = Invoice::with('order')->findOrFail($invoiceId);

        if (!$invoice->order || $invoice->order->user_id !== Auth::id()) {
            return response()->json(['message' => 'Bạn không có quyền thanh toán hóa đơn này'], 403);
        }

        if ($invoice->status === 'paid') {
            return response()->json([
                'message' => 'Hóa đơn đã được thanh toán',
                'status' => 'paid',
            ]);
        }

        $partnerCode = env('MOMO_PARTNER_CODE');
        $accessKey = env('MOMO_ACCESS_KEY');
        $secretKey = env('MOMO_SECRET_KEY');
        $endpoint = env('MOMO_ENDPOINT', 'https://test-payment.momo.vn/v2/gateway/api/create');
        $redirectUrl = env('MOMO_REDIRECT_URL');
        $ipnUrl = env('MOMO_IPN_URL');

        if (!$partnerCode || !$accessKey || !$secretKey || !$redirectUrl || !$ipnUrl) {
            return response()->json([
                'message' => 'Thiếu cấu hình MOMO trong file .env'
            ], 500);
        }

        $orderId = 'INV' . $invoice->id . '-' . now()->format('YmdHis') . '-' . Str::random(6);
        $requestId = $orderId;
        $amount = (string) ((int) round($invoice->amount));
        $orderInfo = 'Thanh toán hóa đơn ' . $invoice->invoice_number;
        $requestType = env('MOMO_REQUEST_TYPE', 'payWithATM');
        $extraData = base64_encode(json_encode([
            'invoice_number' => $invoice->invoice_number,
        ]));

        $rawHash = "accessKey={$accessKey}&amount={$amount}&extraData={$extraData}&ipnUrl={$ipnUrl}&orderId={$orderId}&orderInfo={$orderInfo}&partnerCode={$partnerCode}&redirectUrl={$redirectUrl}&requestId={$requestId}&requestType={$requestType}";
        $signature = hash_hmac('sha256', $rawHash, $secretKey);

        $payload = [
            'partnerCode' => $partnerCode,
            'partnerName' => 'Laptop Store',
            'storeId' => 'LaptopStore',
            'requestId' => $requestId,
            'amount' => $amount,
            'orderId' => $orderId,
            'orderInfo' => $orderInfo,
            'redirectUrl' => $redirectUrl,
            'ipnUrl' => $ipnUrl,
            'lang' => 'vi',
            'requestType' => $requestType,
            'autoCapture' => true,
            'extraData' => $extraData,
            'signature' => $signature,
        ];

        $response = Http::post($endpoint, $payload);
        $result = $response->json();

        if (!$response->successful() || !isset($result['payUrl'])) {
            Log::error('MOMO create payment failed', [
                'status' => $response->status(),
                'response' => $result,
            ]);

            return response()->json([
                'message' => 'Không tạo được thanh toán MOMO',
                'details' => $result['message'] ?? 'Unknown error',
            ], 500);
        }

        if ($invoice->status === 'cancelled') {
            $invoice->update(['status' => 'unpaid']);
            $invoice->order->update(['payment_status' => 'pending']);
        }

        return response()->json(['redirect_url' => $result['payUrl']]);
    }

    //TODO Xử lý kết quả thanh toán từ MOMO
    public function momoReturn(Request $request)
    {
        $clientUrl = env('DOMAIN_CLIENT', 'http://localhost:3000');
        $invoice = $this->findInvoiceFromMomoRequest($request);

        if (!$invoice) {
            return redirect()->to("$clientUrl/check-payment-status?status=error&message=Hóa đơn không tồn tại");
        }

        if ((string) $request->resultCode === '0') {
            // TODO Cập nhật hóa đơn
            $invoice->update([
                'status' => 'paid',
                'payment_date' => now(),
            ]);

            // TODO Cập nhật đơn hàng
            $order = Order::where('id', $invoice->order_id)->first();
            if ($order) {
                $order->update(['payment_status' => 'paid']);
            }

            // TODO Redirect về FE
            return redirect()->to("$clientUrl/check-payment-status?invoice_number=" . $invoice->invoice_number);
        } else {
            // TODO Cập nhật trạng thái thất bại
            $invoice->update(['status' => 'cancelled']);

            $order = Order::where('id', $invoice->order_id)->first();
            if ($order) {
                $order->update(['payment_status' => 'failed']);
            }

            return redirect()->to("$clientUrl/check-payment-status?invoice_number=" . $invoice->invoice_number);
        }
    }

    public function getPaymentStatus(Request $request)
    {
        $invoice = Invoice::where('invoice_number', $request->invoice_number)->first();

        if (!$invoice) {
            return response()->json([
                'status' => 'error',
                'message' => 'Hóa đơn không tồn tại'
            ], 404);
        }

        return response()->json([
            'status' => $invoice->status === 'paid' ? 'success' : ($invoice->status === 'cancelled' ? 'failed' : 'pending'),
            'message' => $invoice->status === 'paid' ? 'Thanh toán thành công' : ($invoice->status === 'cancelled' ? 'Thanh toán thất bại' : 'Chưa thanh toán')
        ]);
    }

    private function findInvoiceFromMomoRequest(Request $request): ?Invoice
    {
        $invoice = Invoice::where('invoice_number', $request->orderId)->first();
        if ($invoice) {
            return $invoice;
        }

        if ($request->filled('extraData')) {
            $decodedExtraData = json_decode(base64_decode($request->extraData), true);
            if (isset($decodedExtraData['invoice_number'])) {
                $invoice = Invoice::where('invoice_number', $decodedExtraData['invoice_number'])->first();
                if ($invoice) {
                    return $invoice;
                }
            }
        }

        if ($request->filled('orderId') && preg_match('/^INV(\d+)-\d{14}-[A-Za-z0-9]+$/', $request->orderId, $matches)) {
            return Invoice::find($matches[1]);
        }

        if ($request->filled('orderId') && preg_match('/^(.+)-\d{14}-[A-Za-z0-9]+$/', $request->orderId, $matches)) {
            return Invoice::where('invoice_number', $matches[1])->first();
        }

        return null;
    }
}
