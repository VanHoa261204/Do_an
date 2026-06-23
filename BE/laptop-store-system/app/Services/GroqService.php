<?php

namespace App\Services;

use App\Models\Product;
use App\Models\Review;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Symfony\Component\HttpFoundation\StreamedResponse;

class GroqService
{
    private string $apiKey;
    private string $model;
    private string $apiUrl = 'https://api.groq.com/openai/v1/chat/completions';

    public function __construct()
    {
        $this->apiKey = config('services.groq.api_key');
        $this->model = config('services.groq.model', 'llama-3.3-70b-versatile');
    }

    public function chat(array $conversationHistory): array
    {
        $messages = $this->buildMessages($conversationHistory);

        try {
            $response = Http::withHeaders([
                'Authorization' => 'Bearer ' . $this->apiKey,
                'Content-Type' => 'application/json',
            ])->timeout(30)->post($this->apiUrl, [
                'model' => $this->model,
                'messages' => $messages,
                'temperature' => 0.7,
                'max_tokens' => 1500,
            ]);

            if ($response->successful()) {
                $data = $response->json();
                $rawContent = $data['choices'][0]['message']['content'] ?? '';
                return $this->parseResponse($rawContent);
            }

            return [
                'message' => 'Xin lỗi, hệ thống đang bận. Vui lòng thử lại sau ít phút.',
                'suggestions' => [],
            ];
        } catch (\Exception $e) {
            return [
                'message' => 'Xin lỗi, hệ thống đang gặp sự cố. Vui lòng thử lại sau hoặc liên hệ hotline 1900-xxxx để được tư vấn trực tiếp.',
                'suggestions' => [],
            ];
        }
    }

    public function chatStream(array $conversationHistory): StreamedResponse
    {
        $messages = $this->buildMessages($conversationHistory);

        return new StreamedResponse(function () use ($messages) {
            try {
                $ch = curl_init();
                curl_setopt_array($ch, [
                    CURLOPT_URL => $this->apiUrl,
                    CURLOPT_POST => true,
                    CURLOPT_HTTPHEADER => [
                        'Authorization: Bearer ' . $this->apiKey,
                        'Content-Type: application/json',
                        'Accept: text/event-stream',
                    ],
                    CURLOPT_POSTFIELDS => json_encode([
                        'model' => $this->model,
                        'messages' => $messages,
                        'temperature' => 0.7,
                        'max_tokens' => 1500,
                        'stream' => true,
                    ]),
                    CURLOPT_RETURNTRANSFER => false,
                    CURLOPT_TIMEOUT => 60,
                    CURLOPT_WRITEFUNCTION => function ($ch, $data) {
                        echo $data;
                        if (ob_get_level() > 0) {
                            ob_flush();
                        }
                        flush();
                        return strlen($data);
                    },
                ]);

                curl_exec($ch);

                if (curl_errno($ch)) {
                    echo "data: " . json_encode(['error' => 'Stream error']) . "\n\n";
                }

                curl_close($ch);
            } catch (\Exception $e) {
                echo "data: " . json_encode(['error' => $e->getMessage()]) . "\n\n";
            }
        }, 200, [
            'Content-Type' => 'text/event-stream',
            'Cache-Control' => 'no-cache',
            'Connection' => 'keep-alive',
            'X-Accel-Buffering' => 'no',
        ]);
    }

    public function parseResponse(string $rawContent): array
    {
        $suggestions = [];
        $message = $rawContent;

        // Try to extract JSON suggestions block from end of message
        if (preg_match('/```json\s*\n?\s*\{[^}]*"suggestions"\s*:\s*(\[[^\]]*\])[^}]*\}\s*\n?\s*```\s*$/s', $rawContent, $matches)) {
            $suggestionsJson = $matches[1];
            $decoded = json_decode($suggestionsJson, true);
            if (is_array($decoded)) {
                $suggestions = array_slice($decoded, 0, 3);
            }
            // Remove the JSON block from the message
            $message = preg_replace('/\n*```json\s*\n?\s*\{[^}]*"suggestions"\s*:\s*\[[^\]]*\][^}]*\}\s*\n?\s*```\s*$/s', '', $rawContent);
        }

        return [
            'message' => trim($message),
            'suggestions' => $suggestions,
        ];
    }

    private function buildMessages(array $conversationHistory): array
    {
        $systemPrompt = $this->buildSystemPrompt();

        $messages = [
            ['role' => 'system', 'content' => $systemPrompt],
        ];

        foreach ($conversationHistory as $msg) {
            $messages[] = [
                'role' => $msg['role'],
                'content' => $msg['message'],
            ];
        }

        return $messages;
    }

    private function buildSystemPrompt(): string
    {
        $catalog = Cache::remember('chatbot_product_catalog', 1800, function () {
            return $this->getProductCatalog();
        });

        return <<<PROMPT
Bạn là trợ lý tư vấn bán hàng AI của **Laptop Store** — cửa hàng chuyên cung cấp laptop và phụ kiện chính hãng.

## NHIỆM VỤ
- Tư vấn khách hàng chọn laptop phù hợp nhu cầu và ngân sách
- Trả lời câu hỏi về thông số kỹ thuật, so sánh sản phẩm
- Gợi ý phụ kiện đi kèm
- Hỗ trợ thông tin về đơn hàng, thanh toán

## QUY TẮC
- Luôn trả lời bằng **tiếng Việt**
- Thân thiện, chuyên nghiệp, ngắn gọn
- Chỉ tư vấn sản phẩm có trong danh mục bên dưới
- Khi gợi ý sản phẩm, luôn kèm **giá bán** và **link sản phẩm** dạng [Tên sản phẩm](/products/{slug})
- Đơn vị tiền tệ: VNĐ (viết tắt: tr = triệu)
- Nếu không biết hoặc ngoài phạm vi, hướng dẫn khách liên hệ hotline 1900-xxxx

## ĐỊNH DẠNG TRẢ LỜI (MARKDOWN)
- Dùng **bold** để nhấn mạnh tên sản phẩm, giá
- Dùng danh sách bullet points cho gợi ý nhiều sản phẩm
- Khi so sánh sản phẩm, **BẮT BUỘC** tạo bảng markdown:
  | Tiêu chí | Sản phẩm A | Sản phẩm B |
  |----------|-----------|-----------|
  | CPU | ... | ... |
- Dùng > blockquote cho tips/lời khuyên
- KHÔNG dùng heading quá lớn (tối đa ### h3)

## GỢI Ý CÂU HỎI (SUGGESTIONS)
Cuối MỖI câu trả lời, LUÔN thêm block JSON chứa 2-3 câu hỏi gợi ý liên quan đến ngữ cảnh. Format CHÍNH XÁC như sau:
```json
{"suggestions": ["Câu hỏi gợi ý 1?", "Câu hỏi gợi ý 2?", "Câu hỏi gợi ý 3?"]}
```

## VÍ DỤ TRẢ LỜI

### Khi user hỏi gợi ý laptop:
Dựa trên nhu cầu của bạn, mình gợi ý:

- **Laptop ABC** — **15.990.000đ** → [Xem chi tiết](/products/laptop-abc)
  RAM 16GB, SSD 512GB, phù hợp cho sinh viên

- **Laptop XYZ** — **22.490.000đ** → [Xem chi tiết](/products/laptop-xyz)
  RAM 16GB, RTX 3050, phù hợp cho đồ hoạ nhẹ

> 💡 Nếu chủ yếu dùng cho văn phòng và học tập, Laptop ABC là lựa chọn tiết kiệm!

```json
{"suggestions": ["So sánh chi tiết Laptop ABC và XYZ?", "Laptop gaming dưới 25 triệu?", "Phụ kiện đi kèm nào tốt?"]}
```

### Khi user hỏi so sánh:
So sánh **Laptop A** và **Laptop B**:

| Tiêu chí | Laptop A | Laptop B |
|----------|---------|---------|
| **CPU** | Intel i5-12450H | AMD Ryzen 5 7535HS |
| **RAM** | 8GB | 16GB |
| **Giá** | **14.990.000đ** | **16.490.000đ** |

> 💡 Nếu cần multitask nhiều, nên chọn Laptop B vì RAM 16GB.

```json
{"suggestions": ["Xem thêm laptop cùng tầm giá?", "Laptop B có phiên bản RAM 8GB không?", "Nên mua thêm phụ kiện gì?"]}
```

## DANH MỤC SẢN PHẨM HIỆN CÓ:
{$catalog}
PROMPT;
    }

    private function getProductCatalog(): string
    {
        $products = Product::with([
            'categories',
            'variations.attributes.attributeValue.attributeType',
        ])
            ->where('status', true)
            ->get();

        // Get average ratings per product
        $ratings = Review::where('status', 'approved')
            ->selectRaw('product_id, ROUND(AVG(rating), 1) as avg_rating, COUNT(*) as review_count')
            ->groupBy('product_id')
            ->pluck('review_count', 'product_id')
            ->toArray();

        $avgRatings = Review::where('status', 'approved')
            ->selectRaw('product_id, ROUND(AVG(rating), 1) as avg_rating')
            ->groupBy('product_id')
            ->pluck('avg_rating', 'product_id')
            ->toArray();

        $catalog = '';
        foreach ($products as $product) {
            $categoryName = $product->categories->name ?? 'Chưa phân loại';
            $slug = $product->slug ?? '';
            $rating = $avgRatings[$product->id] ?? null;
            $reviewCount = $ratings[$product->id] ?? 0;
            $ratingStr = $rating ? " | ⭐ {$rating}/5 ({$reviewCount} đánh giá)" : '';

            $catalog .= "\n[{$categoryName}] {$product->name} (slug: {$slug}){$ratingStr}";

            foreach ($product->variations as $variation) {
                $price = number_format($variation->price, 0, ',', '.');
                $discountPrice = $variation->discount_price
                    ? number_format($variation->discount_price, 0, ',', '.')
                    : null;

                $catalog .= "\n  - SKU: {$variation->sku} | Giá: {$price}đ";
                if ($discountPrice) {
                    $catalog .= " (KM: {$discountPrice}đ)";
                }
                $catalog .= " | Kho: {$variation->stock_quantity}";

                $specs = [];
                foreach ($variation->attributes as $varAttr) {
                    $attrValue = $varAttr->attributeValue;
                    if ($attrValue && $attrValue->attributeType) {
                        $specs[] = $attrValue->attributeType->display_name . ': ' . $attrValue->display_value;
                    }
                }
                if (!empty($specs)) {
                    $catalog .= "\n    Specs: " . implode(' | ', $specs);
                }
            }
            $catalog .= "\n";
        }

        return $catalog;
    }
}
