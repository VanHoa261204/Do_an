import React from "react";

const defaultSuggestions = [
  "Laptop cho sinh viên?",
  "Laptop gaming dưới 20 triệu?",
  "So sánh Dell vs Asus?",
];

const SuggestedQuestions = ({ suggestions, onSelect, disabled }) => {
  const items = suggestions?.length > 0 ? suggestions : defaultSuggestions;

  return (
    <div className="flex flex-wrap gap-1.5 px-1 py-1">
      {items.map((question, index) => (
        <button
          key={index}
          onClick={() => onSelect(question)}
          disabled={disabled}
          className="text-xs bg-white border border-blue-200 text-blue-600 rounded-full px-3 py-1.5 hover:bg-blue-50 hover:border-blue-300 transition-colors disabled:opacity-50 disabled:cursor-not-allowed text-left leading-snug"
        >
          {question}
        </button>
      ))}
    </div>
  );
};

export default SuggestedQuestions;
