import React, { useState, useEffect, useRef, useCallback } from "react";
import { useAuth } from "../../Contexts/AuthContext";
import chatbotApi from "../../api/ChatbotApi/chatbotApi";
import MessageBubble from "./MessageBubble";
import TypingIndicator from "./TypingIndicator";
import SuggestedQuestions from "./SuggestedQuestions";

const getSessionId = () => {
  let sessionId = localStorage.getItem("chatbot_session_id");
  if (!sessionId) {
    sessionId = crypto.randomUUID();
    localStorage.setItem("chatbot_session_id", sessionId);
  }
  return sessionId;
};

const WELCOME_MESSAGE = {
  id: "welcome",
  role: "assistant",
  message:
    "Xin chào! 👋 Mình là trợ lý tư vấn của **Laptop Store**.\n\nMình có thể giúp bạn:\n- Tư vấn chọn laptop phù hợp nhu cầu\n- So sánh các sản phẩm\n- Thông tin về giá và khuyến mãi\n\nBạn cần tư vấn gì hôm nay?",
  created_at: new Date().toISOString(),
};

const MIN_WIDTH = 340;
const MIN_HEIGHT = 420;
const MAX_WIDTH = 600;
const MAX_HEIGHT = 700;

const ChatbotWindow = ({ onClose }) => {
  const { access_token } = useAuth();
  const [messages, setMessages] = useState([]);
  const [input, setInput] = useState("");
  const [loading, setLoading] = useState(false);
  const [historyLoaded, setHistoryLoaded] = useState(false);
  const [suggestions, setSuggestions] = useState([]);
  const [rateLimited, setRateLimited] = useState(false);
  const [size, setSize] = useState({ width: 380, height: 520 });

  const messagesEndRef = useRef(null);
  const inputRef = useRef(null);
  const sessionId = useRef(getSessionId());
  const resizingRef = useRef(false);
  const windowRef = useRef(null);

  const scrollToBottom = () => {
    messagesEndRef.current?.scrollIntoView({ behavior: "smooth" });
  };

  useEffect(() => {
    scrollToBottom();
  }, [messages, loading]);

  useEffect(() => {
    if (!historyLoaded) {
      loadHistory();
    }
    inputRef.current?.focus();
  }, []);

  const loadHistory = async () => {
    try {
      const res = await chatbotApi.getHistory(sessionId.current);
      if (res.data?.data?.length > 0) {
        setMessages(res.data.data);
      } else {
        // Show welcome message for new sessions
        setMessages([WELCOME_MESSAGE]);
      }
    } catch {
      setMessages([WELCOME_MESSAGE]);
    } finally {
      setHistoryLoaded(true);
    }
  };

  const handleSend = async (text) => {
    const msgText = (text || input).trim();
    if (!msgText || loading) return;

    const userMsg = {
      role: "user",
      message: msgText,
      id: Date.now(),
      created_at: new Date().toISOString(),
    };
    setMessages((prev) => [...prev, userMsg]);
    setInput("");
    setLoading(true);
    setSuggestions([]);
    setRateLimited(false);

    // Try streaming first, fallback to regular
    try {
      await handleStreamSend(msgText);
    } catch (streamErr) {
      // If streaming fails (e.g. 429), try to detect rate limit
      if (streamErr.message?.includes("429")) {
        setRateLimited(true);
        setMessages((prev) => [
          ...prev,
          {
            role: "assistant",
            message:
              "⚠️ Bạn đã gửi quá nhiều tin nhắn. Vui lòng đợi 1 phút rồi thử lại.",
            id: Date.now() + 1,
            created_at: new Date().toISOString(),
          },
        ]);
        setLoading(false);
        return;
      }

      // Fallback to non-streaming
      try {
        await handleRegularSend(msgText);
      } catch (err) {
        handleSendError(err);
      }
    }

    setLoading(false);
  };

  const handleStreamSend = async (text) => {
    const streamMsgId = Date.now() + 1;

    // Add placeholder for bot message
    setMessages((prev) => [
      ...prev,
      {
        id: streamMsgId,
        role: "assistant",
        message: "",
        created_at: new Date().toISOString(),
      },
    ]);

    const fullContent = await chatbotApi.sendMessageStream(
      text,
      sessionId.current,
      access_token || null,
      (partialContent) => {
        setMessages((prev) =>
          prev.map((msg) =>
            msg.id === streamMsgId ? { ...msg, message: partialContent } : msg
          )
        );
      }
    );

    // Save the streamed message and get suggestions
    try {
      const saveRes = await chatbotApi.saveStreamedMessage(
        fullContent,
        sessionId.current
      );
      if (saveRes.data?.data?.suggestions?.length > 0) {
        setSuggestions(saveRes.data.data.suggestions);
      }
      // Update message with DB id and parsed content
      const parsedMessage = stripSuggestionsJson(fullContent);
      setMessages((prev) =>
        prev.map((msg) =>
          msg.id === streamMsgId
            ? { ...msg, id: saveRes.data.data.id, message: parsedMessage }
            : msg
        )
      );
    } catch {
      // Even if save fails, the message is displayed
      const parsedMessage = stripSuggestionsJson(fullContent);
      setMessages((prev) =>
        prev.map((msg) =>
          msg.id === streamMsgId ? { ...msg, message: parsedMessage } : msg
        )
      );
    }
  };

  const handleRegularSend = async (text) => {
    const res = await chatbotApi.sendMessage(
      text,
      sessionId.current,
      access_token || null
    );
    if (res.data?.data) {
      setMessages((prev) => [...prev, res.data.data]);
      if (res.data.data.suggestions?.length > 0) {
        setSuggestions(res.data.data.suggestions);
      }
    }
  };

  const handleSendError = (err) => {
    if (err?.response?.status === 429) {
      setRateLimited(true);
      setMessages((prev) => [
        ...prev,
        {
          role: "assistant",
          message:
            "⚠️ Bạn đã gửi quá nhiều tin nhắn. Vui lòng đợi 1 phút rồi thử lại.",
          id: Date.now() + 1,
          created_at: new Date().toISOString(),
        },
      ]);
    } else {
      setMessages((prev) => [
        ...prev,
        {
          role: "assistant",
          message: "Xin lỗi, đã có lỗi xảy ra. Vui lòng thử lại sau.",
          id: Date.now() + 1,
          created_at: new Date().toISOString(),
        },
      ]);
    }
    setLoading(false);
  };

  const stripSuggestionsJson = (text) => {
    return text
      .replace(
        /\n*```json\s*\n?\s*\{[^}]*"suggestions"\s*:\s*\[[^\]]*\][^}]*\}\s*\n?\s*```\s*$/s,
        ""
      )
      .trim();
  };

  const handleSuggestionClick = (question) => {
    if (!loading) {
      handleSend(question);
    }
  };

  const handleClearChat = async () => {
    try {
      await chatbotApi.clearHistory(sessionId.current);
      // Generate new session
      const newSessionId = crypto.randomUUID();
      localStorage.setItem("chatbot_session_id", newSessionId);
      sessionId.current = newSessionId;
      setMessages([WELCOME_MESSAGE]);
      setSuggestions([]);
    } catch {
      // Ignore
    }
  };

  const handleKeyDown = (e) => {
    if (e.key === "Enter" && !e.shiftKey) {
      e.preventDefault();
      handleSend();
    }
  };

  // Resize handlers
  const handleResizeStart = useCallback((e) => {
    e.preventDefault();
    resizingRef.current = true;
    const startX = e.clientX;
    const startY = e.clientY;
    const startWidth = size.width;
    const startHeight = size.height;

    const handleMouseMove = (moveEvent) => {
      if (!resizingRef.current) return;
      const newWidth = Math.min(
        MAX_WIDTH,
        Math.max(MIN_WIDTH, startWidth - (moveEvent.clientX - startX))
      );
      const newHeight = Math.min(
        MAX_HEIGHT,
        Math.max(MIN_HEIGHT, startHeight - (moveEvent.clientY - startY))
      );
      setSize({ width: newWidth, height: newHeight });
    };

    const handleMouseUp = () => {
      resizingRef.current = false;
      document.removeEventListener("mousemove", handleMouseMove);
      document.removeEventListener("mouseup", handleMouseUp);
    };

    document.addEventListener("mousemove", handleMouseMove);
    document.addEventListener("mouseup", handleMouseUp);
  }, [size]);

  return (
    <div
      ref={windowRef}
      className="fixed bottom-20 right-4 bg-white rounded-2xl shadow-2xl flex flex-col z-50 border border-gray-200 overflow-hidden"
      style={{ width: `${size.width}px`, height: `${size.height}px` }}
    >
      {/* Resize handle */}
      <div
        className="absolute top-0 left-0 w-4 h-4 cursor-nw-resize z-10 group"
        onMouseDown={handleResizeStart}
      >
        <div className="w-2 h-2 border-t-2 border-l-2 border-gray-400 rounded-tl-lg mt-1 ml-1 opacity-0 group-hover:opacity-100 transition-opacity" />
      </div>

      {/* Header */}
      <div className="bg-blue-600 text-white px-4 py-3 flex items-center justify-between flex-shrink-0 rounded-t-2xl">
        <div className="flex items-center gap-2">
          <span className="text-lg">💬</span>
          <div>
            <h3 className="font-semibold text-sm">Tư vấn Laptop Store</h3>
            <p className="text-xs text-blue-100">Trực tuyến</p>
          </div>
        </div>
        <div className="flex items-center gap-1">
          <button
            onClick={handleClearChat}
            className="text-white hover:bg-blue-700 rounded-full w-7 h-7 flex items-center justify-center transition-colors"
            title="Xóa lịch sử chat"
          >
            <svg
              xmlns="http://www.w3.org/2000/svg"
              viewBox="0 0 20 20"
              fill="currentColor"
              className="w-4 h-4"
            >
              <path
                fillRule="evenodd"
                d="M8.75 1A2.75 2.75 0 006 3.75v.443c-.795.077-1.584.176-2.365.298a.75.75 0 10.23 1.482l.149-.022.841 10.518A2.75 2.75 0 007.596 19h4.807a2.75 2.75 0 002.742-2.53l.841-10.519.149.023a.75.75 0 00.23-1.482A41.03 41.03 0 0014 4.193V3.75A2.75 2.75 0 0011.25 1h-2.5zM10 4c.84 0 1.673.025 2.5.075V3.75c0-.69-.56-1.25-1.25-1.25h-2.5c-.69 0-1.25.56-1.25 1.25v.325C8.327 4.025 9.16 4 10 4zM8.58 7.72a.75.75 0 00-1.5.06l.3 7.5a.75.75 0 101.5-.06l-.3-7.5zm4.34.06a.75.75 0 10-1.5-.06l-.3 7.5a.75.75 0 101.5.06l.3-7.5z"
                clipRule="evenodd"
              />
            </svg>
          </button>
          <button
            onClick={onClose}
            className="text-white hover:bg-blue-700 rounded-full w-7 h-7 flex items-center justify-center transition-colors"
          >
            ✕
          </button>
        </div>
      </div>

      {/* Messages */}
      <div className="flex-1 overflow-y-auto px-4 py-3">
        {messages.map((msg, index) => (
          <MessageBubble key={msg.id || index} message={msg} />
        ))}
        {loading && <TypingIndicator />}
        <div ref={messagesEndRef} />
      </div>

      {/* Suggested Questions */}
      {!loading && historyLoaded && (
        <div className="px-3 pb-1 flex-shrink-0">
          <SuggestedQuestions
            suggestions={suggestions}
            onSelect={handleSuggestionClick}
            disabled={loading}
          />
        </div>
      )}

      {/* Rate limit warning */}
      {rateLimited && (
        <div className="px-3 py-1 flex-shrink-0">
          <p className="text-xs text-red-500 text-center">
            Đã đạt giới hạn tin nhắn. Vui lòng đợi 1 phút.
          </p>
        </div>
      )}

      {/* Input */}
      <div className="border-t border-gray-200 px-3 py-2.5 flex-shrink-0">
        <div className="flex items-center gap-2">
          <input
            ref={inputRef}
            type="text"
            value={input}
            onChange={(e) => setInput(e.target.value)}
            onKeyDown={handleKeyDown}
            placeholder="Nhập tin nhắn..."
            className="flex-1 border border-gray-300 rounded-full px-4 py-2 text-sm focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500"
            disabled={loading}
          />
          <button
            onClick={() => handleSend()}
            disabled={!input.trim() || loading}
            className="bg-blue-600 text-white rounded-full w-9 h-9 flex items-center justify-center hover:bg-blue-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors flex-shrink-0"
          >
            <svg
              xmlns="http://www.w3.org/2000/svg"
              viewBox="0 0 24 24"
              fill="currentColor"
              className="w-4 h-4"
            >
              <path d="M3.478 2.404a.75.75 0 0 0-.926.941l2.432 7.905H13.5a.75.75 0 0 1 0 1.5H4.984l-2.432 7.905a.75.75 0 0 0 .926.94 60.519 60.519 0 0 0 18.445-8.986.75.75 0 0 0 0-1.218A60.517 60.517 0 0 0 3.478 2.404Z" />
            </svg>
          </button>
        </div>
      </div>
    </div>
  );
};

export default ChatbotWindow;
