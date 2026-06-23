import { http, baseUrl } from "../../constants/config";

const chatbotApi = {
  sendMessage: function (message, sessionId, accessToken = null) {
    const config = {
      headers: {
        "Content-Type": "application/json",
      },
    };
    if (accessToken) {
      config.headers.Authorization = `Bearer ${accessToken}`;
    }
    return http.post(
      "chatbot/message",
      { message, session_id: sessionId },
      config
    );
  },

  sendMessageStream: async function (message, sessionId, accessToken = null, onChunk) {
    const headers = {
      "Content-Type": "application/json",
      Accept: "text/event-stream",
    };
    if (accessToken) {
      headers.Authorization = `Bearer ${accessToken}`;
    }

    const response = await fetch(`${baseUrl}/api/chatbot/message/stream`, {
      method: "POST",
      headers,
      body: JSON.stringify({ message, session_id: sessionId }),
    });

    if (!response.ok) {
      throw new Error(`HTTP ${response.status}`);
    }

    const reader = response.body.getReader();
    const decoder = new TextDecoder();
    let fullContent = "";
    let buffer = "";

    while (true) {
      const { done, value } = await reader.read();
      if (done) break;

      buffer += decoder.decode(value, { stream: true });
      const lines = buffer.split("\n");
      buffer = lines.pop(); // Keep incomplete line in buffer

      for (const line of lines) {
        if (line.startsWith("data: ")) {
          const data = line.slice(6).trim();
          if (data === "[DONE]") continue;

          try {
            const parsed = JSON.parse(data);
            const content = parsed.choices?.[0]?.delta?.content;
            if (content) {
              fullContent += content;
              onChunk(fullContent);
            }
          } catch {
            // Skip unparseable chunks
          }
        }
      }
    }

    return fullContent;
  },

  saveStreamedMessage: function (message, sessionId) {
    return http.post("chatbot/message/save-stream", {
      message,
      session_id: sessionId,
    });
  },

  getHistory: function (sessionId) {
    return http.get("chatbot/history", {
      params: { session_id: sessionId },
    });
  },

  clearHistory: function (sessionId) {
    return http.delete("chatbot/history", {
      data: { session_id: sessionId },
    });
  },
};

export default chatbotApi;
