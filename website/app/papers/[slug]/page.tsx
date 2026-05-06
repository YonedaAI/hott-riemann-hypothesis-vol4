import type { Metadata } from 'next';
import { notFound } from 'next/navigation';
import { readFileSync } from 'fs';
import { join } from 'path';
import Link from 'next/link';
import Image from 'next/image';
import papers from '../../../papers.json';
import { renderMath } from '../../../lib/render-math';
import { extractHeadings } from '../../../lib/extract-headings';
import { absoluteUrl } from '../../../lib/site';
import { TableOfContents } from '../../../components/TableOfContents';
import { PaperContent } from '../../../components/PaperContent';

interface Props {
  params: { slug: string };
}

export async function generateStaticParams() {
  return papers.map(paper => ({ slug: paper.slug }));
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const paper = papers.find(p => p.slug === params.slug);
  if (!paper) return {};

  const ogImage = absoluteUrl(`/og/${paper.slug}.png`);

  return {
    title: paper.title,
    description: paper.abstract,
    openGraph: {
      title: paper.title,
      description: paper.abstract,
      type: 'article',
      url: absoluteUrl(`/papers/${paper.slug}/`),
      images: [{ url: ogImage, width: 1200, height: 630 }],
    },
    twitter: {
      card: 'summary_large_image',
      title: paper.title,
      description: paper.abstract,
      images: [ogImage],
    },
  };
}

function normalizePaperHtml(html: string): string {
  return html.replace(/<h([1-5])(\s[^>]*)?>([\s\S]*?)<\/h\1>/gi, (_match, level, attrs = '', content) => {
    const nextLevel = Number(level) + 1;
    return `<h${nextLevel}${attrs}>${content}</h${nextLevel}>`;
  });
}

export default function PaperPage({ params }: Props) {
  const paper = papers.find(p => p.slug === params.slug);
  if (!paper) notFound();

  const currentIndex = papers.findIndex(p => p.slug === params.slug);
  const prevPaper = currentIndex > 0 ? papers[currentIndex - 1] : null;
  const nextPaper = currentIndex < papers.length - 1 ? papers[currentIndex + 1] : null;

  // Load pandoc HTML
  const htmlPath = join(
    process.cwd(),
    '..',
    'docs',
    'papers',
    `${params.slug}.html`
  );

  let rawHtml = '';
  try {
    rawHtml = readFileSync(htmlPath, 'utf-8');
  } catch {
    rawHtml = '<p>Paper content not available.</p>';
  }

  const renderedHtml = normalizePaperHtml(renderMath(rawHtml));

  const headings = extractHeadings(renderedHtml);

  return (
    <div style={{ maxWidth: '1400px', margin: '0 auto', padding: '0 1.5rem' }}>
      <header style={{
        padding: '2.5rem 0 2rem',
        borderBottom: '1px solid var(--border)',
        marginBottom: '0',
      }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', marginBottom: '1rem', flexWrap: 'wrap' }}>
          <Link href="/" style={{ color: 'var(--text-dim)', fontSize: '0.875rem', textDecoration: 'none', display: 'flex', alignItems: 'center', gap: '0.375rem' }}>
            <svg aria-hidden="true" focusable="false" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
              <path d="M19 12H5M12 5l-7 7 7 7"/>
            </svg>
            All Papers
          </Link>
          <span style={{ color: 'var(--text-dim)' }}>/</span>
          <span className="part-badge">{paper.part}</span>
          {paper.hasCode && (
            <span style={{
              fontFamily: 'var(--font-jetbrains)',
              fontSize: '0.875rem',
              color: 'var(--success)',
              border: '1px solid rgba(16, 185, 129, 0.3)',
              borderRadius: '3px',
              padding: '0.1rem 0.375rem',
            }}>
              + code
            </span>
          )}
        </div>

        <div style={{ display: 'flex', gap: '2rem', alignItems: 'flex-start', flexWrap: 'wrap' }}>
          <div style={{ flex: 1, minWidth: 0 }}>
            <h1 style={{
              fontSize: 'clamp(1.5rem, 3vw, 2.25rem)',
              fontWeight: 700,
              fontFamily: 'var(--font-crimson)',
              lineHeight: 1.2,
              marginBottom: '1rem',
              color: 'var(--text)',
            }}>
              {paper.title}
            </h1>
            <p style={{
              color: 'var(--text-muted)',
              fontSize: '1rem',
              lineHeight: 1.7,
              maxWidth: '680px',
              marginBottom: '1.25rem',
            }}>
              {paper.abstract}
            </p>
            <div style={{ display: 'flex', gap: '0.75rem', flexWrap: 'wrap' }}>
              <a href={`/pdf/${paper.slug}.pdf`} className="btn-secondary" target="_blank" rel="noopener noreferrer">
                <svg aria-hidden="true" focusable="false" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                  <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
                  <polyline points="7 10 12 15 17 10"/>
                  <line x1="12" y1="15" x2="12" y2="3"/>
                </svg>
                Download PDF
              </a>
              <span style={{
                display: 'inline-flex',
                alignItems: 'center',
                gap: '0.375rem',
                color: 'var(--text-dim)',
                fontSize: '0.875rem',
              }}>
                <svg aria-hidden="true" focusable="false" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                  <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                  <polyline points="14 2 14 8 20 8"/>
                </svg>
                {paper.pages} pages
              </span>
              <span style={{
                display: 'inline-flex',
                alignItems: 'center',
                gap: '0.375rem',
                color: 'var(--text-dim)',
                fontSize: '0.875rem',
                fontFamily: 'var(--font-jetbrains)',
              }}>
                {paper.category}
              </span>
            </div>
          </div>
          {/* Cover image */}
          <div style={{ position: 'relative', width: '160px', height: '120px', flexShrink: 0, borderRadius: '8px', overflow: 'hidden', border: '1px solid var(--border)' }}>
            <Image src={paper.image} alt={paper.title} fill style={{ objectFit: 'cover' }} />
          </div>
        </div>
      </header>

      {/* Content layout: sidebar + paper */}
      <div style={{
        display: 'grid',
        gridTemplateColumns: '240px 1fr',
        gap: '3rem',
        paddingTop: '2rem',
        paddingBottom: '4rem',
        alignItems: 'start',
      }}
        className="paper-layout"
      >
        <aside aria-label="Paper contents" style={{
          position: 'sticky',
          top: '80px',
          maxHeight: 'calc(100vh - 100px)',
          overflowY: 'auto',
          paddingBottom: '1rem',
        }}>
          <div style={{ marginBottom: '0.75rem', padding: '0 0.75rem' }}>
            <span style={{
              fontSize: '0.875rem',
              color: 'var(--text-dim)',
              textTransform: 'uppercase',
              letterSpacing: '0.1em',
              fontFamily: 'var(--font-jetbrains)',
              fontWeight: 600,
            }}>
              Contents
            </span>
          </div>
          <TableOfContents headings={headings} />
        </aside>

        <article>
          <PaperContent html={renderedHtml} />

          <nav aria-label="Paper pagination" style={{
            display: 'grid',
            gridTemplateColumns: '1fr 1fr',
            gap: '1rem',
            marginTop: '3rem',
            paddingTop: '2rem',
            borderTop: '1px solid var(--border)',
          }}
            className="paper-nav"
          >
            {prevPaper ? (
              <Link href={`/papers/${prevPaper.slug}/`} style={{
                display: 'block',
                padding: '1rem',
                background: 'var(--surface)',
                border: '1px solid var(--border)',
                borderRadius: '8px',
                textDecoration: 'none',
                transition: 'all 0.2s ease',
              }}
                className="paper-nav-item"
              >
                <div style={{ color: 'var(--text-dim)', fontSize: '0.875rem', marginBottom: '0.375rem', display: 'flex', alignItems: 'center', gap: '0.375rem' }}>
                  <svg aria-hidden="true" focusable="false" width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                    <path d="M19 12H5M12 5l-7 7 7 7"/>
                  </svg>
                  Previous
                </div>
                <div style={{ color: 'var(--text-muted)', fontSize: '0.875rem', fontWeight: 500, lineHeight: 1.4 }}>
                  {prevPaper.shortTitle}
                </div>
              </Link>
            ) : <div />}

            {nextPaper ? (
              <Link href={`/papers/${nextPaper.slug}/`} style={{
                display: 'block',
                padding: '1rem',
                background: 'var(--surface)',
                border: '1px solid var(--border)',
                borderRadius: '8px',
                textDecoration: 'none',
                textAlign: 'right',
                transition: 'all 0.2s ease',
              }}
                className="paper-nav-item"
              >
                <div style={{ color: 'var(--text-dim)', fontSize: '0.875rem', marginBottom: '0.375rem', display: 'flex', alignItems: 'center', justifyContent: 'flex-end', gap: '0.375rem' }}>
                  Next
                  <svg aria-hidden="true" focusable="false" width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                    <path d="M5 12h14M12 5l7 7-7 7"/>
                  </svg>
                </div>
                <div style={{ color: 'var(--text-muted)', fontSize: '0.875rem', fontWeight: 500, lineHeight: 1.4 }}>
                  {nextPaper.shortTitle}
                </div>
              </Link>
            ) : <div />}
          </nav>
        </article>
      </div>

      <a href={`/pdf/${paper.slug}.pdf`} className="pdf-download-btn" target="_blank" rel="noopener noreferrer">
        <svg aria-hidden="true" focusable="false" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
          <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
          <polyline points="7 10 12 15 17 10"/>
          <line x1="12" y1="15" x2="12" y2="3"/>
        </svg>
        PDF
      </a>

      <style>{`
        @media (max-width: 1023px) {
          .paper-layout {
            grid-template-columns: 1fr !important;
          }
          .paper-layout > aside {
            display: none;
          }
        }
        @media (max-width: 639px) {
          .paper-nav {
            grid-template-columns: 1fr !important;
          }
        }
        .paper-nav-item:hover {
          border-color: var(--accent) !important;
          background: var(--surface-hover) !important;
        }
      `}</style>
    </div>
  );
}
