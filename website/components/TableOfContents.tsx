'use client';

import { useCallback, useEffect, useState } from 'react';

interface Heading {
  id: string;
  text: string;
  level: number;
}

interface TableOfContentsProps {
  headings: Heading[];
}

export function TableOfContents({ headings }: TableOfContentsProps) {
  const [activeId, setActiveId] = useState('');
  const [isOpen, setIsOpen] = useState(false);

  const updateActiveHeading = useCallback(() => {
    const threshold = Math.min(window.innerHeight * 0.45, 320);
    let current = headings[0]?.id || '';

    for (const { id } of headings) {
      const el = document.getElementById(id);
      if (!el) continue;

      if (el.getBoundingClientRect().top <= threshold) {
        current = id;
      } else {
        break;
      }
    }

    setActiveId(current);
  }, [headings]);

  useEffect(() => {
    let frame = 0;
    const onScroll = () => {
      window.cancelAnimationFrame(frame);
      frame = window.requestAnimationFrame(updateActiveHeading);
    };

    window.addEventListener('scroll', onScroll, { passive: true });
    window.addEventListener('resize', onScroll, { passive: true });
    updateActiveHeading();

    return () => {
      window.cancelAnimationFrame(frame);
      window.removeEventListener('scroll', onScroll);
      window.removeEventListener('resize', onScroll);
    };
  }, [updateActiveHeading]);

  if (headings.length === 0) return null;

  return (
    <>
      <button
        onClick={() => setIsOpen(!isOpen)}
        className="lg:hidden fixed bottom-24 right-6 flex min-h-11 items-center gap-2 rounded-full px-4 py-2 text-sm font-medium"
        style={{
          background: 'var(--surface)',
          border: '1px solid var(--border)',
          color: 'var(--text-muted)',
          zIndex: 60,
        }}
        aria-label="Toggle table of contents"
        aria-expanded={isOpen}
      >
        <svg aria-hidden="true" focusable="false" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
          <line x1="3" y1="6" x2="21" y2="6"/>
          <line x1="3" y1="12" x2="15" y2="12"/>
          <line x1="3" y1="18" x2="18" y2="18"/>
        </svg>
        Contents
      </button>

      {isOpen && (
        <div
          className="fixed inset-0 lg:hidden"
          style={{ background: 'rgba(0,0,0,0.5)', zIndex: 50 }}
          onClick={() => setIsOpen(false)}
          aria-hidden="true"
        />
      )}

      <div
        className={`fixed bottom-0 left-0 right-0 transition-transform duration-300 lg:hidden ${isOpen ? 'translate-y-0' : 'translate-y-full'}`}
        style={{
          background: 'var(--surface)',
          borderTop: '1px solid var(--border)',
          maxHeight: '70vh',
          overflowY: 'auto',
          padding: '1rem',
          zIndex: 60,
        }}
      >
        <div className="flex items-center justify-between mb-3">
          <span style={{ color: 'var(--text-muted)', fontSize: '0.875rem', textTransform: 'uppercase', letterSpacing: '0.08em', fontWeight: 600 }}>
            Contents
          </span>
          <button
            onClick={() => setIsOpen(false)}
            className="flex min-h-11 min-w-11 items-center justify-center"
            style={{ color: 'var(--text-dim)' }}
            aria-label="Close table of contents"
          >
            <svg aria-hidden="true" focusable="false" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
              <line x1="18" y1="6" x2="6" y2="18"/>
              <line x1="6" y1="6" x2="18" y2="18"/>
            </svg>
          </button>
        </div>
        <nav className="toc" aria-label="Table of contents">
          {headings.map(({ id, text, level }) => (
            <a
              key={id}
              href={`#${id}`}
              onClick={() => setIsOpen(false)}
              className={`toc-item ${level === 3 ? 'toc-sub' : ''} ${activeId === id ? 'toc-active' : ''}`}
            >
              {text}
            </a>
          ))}
        </nav>
      </div>

      {/* Desktop TOC sidebar */}
      <nav className="toc hidden lg:block" aria-label="Table of contents">
        {headings.map(({ id, text, level }) => (
          <a
            key={id}
            href={`#${id}`}
            className={`toc-item ${level === 3 ? 'toc-sub' : ''} ${activeId === id ? 'toc-active' : ''}`}
          >
            {text}
          </a>
        ))}
      </nav>
    </>
  );
}
