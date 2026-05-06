'use client';

import { useCallback } from 'react';

interface PaperContentProps {
  html: string;
}

// This component renders pre-processed paper HTML.
// The content is our own pandoc/KaTeX build-time output, not user-supplied input.
// We bypass React's virtual DOM to avoid hydration mismatches with KaTeX-rendered math spans.
export function PaperContent({ html }: PaperContentProps) {
  const contentRef = useCallback(
    (node: HTMLDivElement | null) => {
      if (node && node.innerHTML !== html) {
        // Safe: html is our own static build-time output (pandoc + KaTeX server-rendered)
        // Using ref callback to bypass React reconciliation which would mangle KaTeX HTML
        node.innerHTML = html;
      }
    },
    [html]
  );

  return <div ref={contentRef} className="paper-content" />;
}
