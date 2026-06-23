import React, { useState } from "react";
import ReactMarkdown from "react-markdown";
import remarkGfm from "remark-gfm";

const formatTime = (dateStr) => {
  if (!dateStr) return null;
  try {
    const date = new Date(dateStr);
    return date.toLocaleTimeString("vi-VN", {
      hour: "2-digit",
      minute: "2-digit",
    });
  } catch {
    return null;
  }
};

const MessageBubble = ({ message }) => {
  const isUser = message.role === "user";
  const [copied, setCopied] = useState(false);
  const [hovered, setHovered] = useState(false);
  const time = formatTime(message.created_at);

  const handleCopy = async () => {
    try {
      await navigator.clipboard.writeText(message.message);
      setCopied(true);
      setTimeout(() => setCopied(false), 1500);
    } catch {
      // Fallback
    }
  };

  return (
    <div
      className={`flex items-start gap-2 mb-3 ${isUser ? "flex-row-reverse" : ""}`}
      onMouseEnter={() => setHovered(true)}
      onMouseLeave={() => setHovered(false)}
    >
      {!isUser && (
        <div className="w-8 h-8 rounded-full bg-gray-300 flex items-center justify-center text-sm flex-shrink-0">
          🤖
        </div>
      )}
      <div className="flex flex-col gap-0.5 max-w-[75%]">
        <div
          className={`rounded-2xl px-4 py-2.5 text-sm leading-relaxed ${
            isUser
              ? "bg-blue-500 text-white rounded-tr-sm"
              : "bg-gray-100 text-gray-800 rounded-tl-sm"
          }`}
        >
          {isUser ? (
            <span className="whitespace-pre-wrap">{message.message}</span>
          ) : (
            <div className="chatbot-markdown">
              <ReactMarkdown
                remarkPlugins={[remarkGfm]}
                components={{
                  a: ({ href, children }) => (
                    <a
                      href={href}
                      className="text-blue-600 underline hover:text-blue-800"
                      target={href?.startsWith("http") ? "_blank" : "_self"}
                      rel="noopener noreferrer"
                    >
                      {children}
                    </a>
                  ),
                  table: ({ children }) => (
                    <div className="overflow-x-auto my-2">
                      <table className="w-full text-xs border-collapse border border-gray-300">
                        {children}
                      </table>
                    </div>
                  ),
                  th: ({ children }) => (
                    <th className="border border-gray-300 bg-gray-200 px-2 py-1 text-left font-semibold">
                      {children}
                    </th>
                  ),
                  td: ({ children }) => (
                    <td className="border border-gray-300 px-2 py-1">
                      {children}
                    </td>
                  ),
                  ul: ({ children }) => (
                    <ul className="list-disc pl-4 my-1 space-y-0.5">{children}</ul>
                  ),
                  ol: ({ children }) => (
                    <ol className="list-decimal pl-4 my-1 space-y-0.5">{children}</ol>
                  ),
                  blockquote: ({ children }) => (
                    <blockquote className="border-l-3 border-blue-400 pl-3 my-2 text-gray-600 italic">
                      {children}
                    </blockquote>
                  ),
                  code: ({ inline, children }) =>
                    inline ? (
                      <code className="bg-gray-200 px-1 py-0.5 rounded text-xs">
                        {children}
                      </code>
                    ) : null,
                  pre: () => null, // Hide code blocks (used for suggestions JSON)
                  p: ({ children }) => <p className="mb-1.5 last:mb-0">{children}</p>,
                  strong: ({ children }) => (
                    <strong className="font-semibold">{children}</strong>
                  ),
                }}
              >
                {message.message}
              </ReactMarkdown>
            </div>
          )}
        </div>
        <div className={`flex items-center gap-1.5 ${isUser ? "flex-row-reverse" : ""}`}>
          {time && (
            <span className="text-[10px] text-gray-400 px-1">{time}</span>
          )}
          {!isUser && hovered && (
            <button
              onClick={handleCopy}
              className="text-[10px] text-gray-400 hover:text-gray-600 transition-colors px-1"
              title="Copy"
            >
              {copied ? "✓ Copied" : "📋 Copy"}
            </button>
          )}
        </div>
      </div>
    </div>
  );
};

export default MessageBubble;
