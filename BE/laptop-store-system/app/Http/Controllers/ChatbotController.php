<?php

namespace App\Http\Controllers;

use App\Models\ChatMessage;
use App\Services\GroqService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ChatbotController extends Controller
{
    private GroqService $groqService;

    public function __construct(GroqService $groqService)
    {
        $this->groqService = $groqService;
    }

    public function sendMessage(Request $request): JsonResponse
    {
        $request->validate([
            'message' => 'required|string|max:1000',
            'session_id' => 'required|string|max:100',
        ]);

        $userId = $request->user()?->id;

        // Save user message
        ChatMessage::create([
            'session_id' => $request->session_id,
            'user_id' => $userId,
            'role' => 'user',
            'message' => $request->message,
        ]);

        // Get recent conversation history
        $history = $this->getConversationHistory($request->session_id);

        // Call Groq API
        $result = $this->groqService->chat($history);

        // Save assistant message
        $saved = ChatMessage::create([
            'session_id' => $request->session_id,
            'user_id' => null,
            'role' => 'assistant',
            'message' => $result['message'],
        ]);

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $saved->id,
                'role' => 'assistant',
                'message' => $result['message'],
                'suggestions' => $result['suggestions'],
                'created_at' => $saved->created_at,
            ],
        ]);
    }

    public function sendMessageStream(Request $request)
    {
        $request->validate([
            'message' => 'required|string|max:1000',
            'session_id' => 'required|string|max:100',
        ]);

        $userId = $request->user()?->id;

        // Save user message
        ChatMessage::create([
            'session_id' => $request->session_id,
            'user_id' => $userId,
            'role' => 'user',
            'message' => $request->message,
        ]);

        // Get recent conversation history
        $history = $this->getConversationHistory($request->session_id);

        // Return SSE stream
        $streamResponse = $this->groqService->chatStream($history);

        // We need to save the full message after streaming completes
        // The frontend will call a separate endpoint to save the complete message
        return $streamResponse;
    }

    public function saveStreamedMessage(Request $request): JsonResponse
    {
        $request->validate([
            'message' => 'required|string|max:10000',
            'session_id' => 'required|string|max:100',
        ]);

        // Parse suggestions from the full message
        $result = $this->groqService->parseResponse($request->message);

        $saved = ChatMessage::create([
            'session_id' => $request->session_id,
            'user_id' => null,
            'role' => 'assistant',
            'message' => $result['message'],
        ]);

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $saved->id,
                'suggestions' => $result['suggestions'],
            ],
        ]);
    }

    public function getHistory(Request $request): JsonResponse
    {
        $request->validate([
            'session_id' => 'required|string|max:100',
        ]);

        $messages = ChatMessage::where('session_id', $request->session_id)
            ->orderBy('created_at', 'asc')
            ->get(['id', 'role', 'message', 'created_at']);

        return response()->json([
            'success' => true,
            'data' => $messages,
        ]);
    }

    public function clearHistory(Request $request): JsonResponse
    {
        $request->validate([
            'session_id' => 'required|string|max:100',
        ]);

        ChatMessage::where('session_id', $request->session_id)->delete();

        return response()->json([
            'success' => true,
            'message' => 'Chat history cleared.',
        ]);
    }

    private function getConversationHistory(string $sessionId): array
    {
        return ChatMessage::where('session_id', $sessionId)
            ->orderBy('created_at', 'desc')
            ->limit(20)
            ->get()
            ->reverse()
            ->values()
            ->map(fn($msg) => ['role' => $msg->role, 'message' => $msg->message])
            ->toArray();
    }
}
