import type { Metadata } from 'next';
import Image from 'next/image';
import Link from 'next/link';
import papers from '../papers.json';
import { absoluteUrl } from '../lib/site';

const homeOgImage = absoluteUrl('/og/og-default.png');

export const metadata: Metadata = {
  title: 'Volume IV — From Formulation to Formal Proof',
  description:
    'Volume IV of the HoTT-Riemann Hypothesis programme formally proves OQ1, OQ3, and OQ5 using Cubical Agda, Directed HoTT, and Condensed Mathematics.',
  openGraph: {
    title: 'Volume IV — From Formulation to Formal Proof',
    description:
      'Volume IV of the HoTT-Riemann Hypothesis programme formally proves OQ1, OQ3, and OQ5 using Cubical Agda, Directed HoTT, and Condensed Mathematics.',
    url: absoluteUrl('/'),
    images: [{ url: homeOgImage, width: 1200, height: 630 }],
  },
  twitter: {
    card: 'summary_large_image',
    title: 'Volume IV — From Formulation to Formal Proof',
    description:
      'Volume IV of the HoTT-Riemann Hypothesis programme formally proves OQ1, OQ3, and OQ5.',
    images: [homeOgImage],
  },
};

export default function HomePage() {
  const primaryPapers = papers.filter(p => ['oq1-cubical-zeta', 'oq3-directed-univalence', 'oq5-langlands-topos'].includes(p.slug));
  const infraPapers = papers.filter(p => p.slug.startsWith('infra-'));
  const synthesisPaper = papers.find(p => p.slug === 'synthesis');

  return (
    <div>
      <section className="hero-bg" style={{ padding: '5rem 1.5rem 4rem', position: 'relative', overflow: 'hidden' }}>
        <div style={{
          position: 'absolute',
          inset: 0,
          background: 'radial-gradient(ellipse 80% 60% at 50% -10%, rgba(124, 58, 237, 0.18) 0%, transparent 70%)',
          pointerEvents: 'none',
        }} />
        <div style={{ maxWidth: '900px', margin: '0 auto', position: 'relative', textAlign: 'center' }}>
          <div style={{ display: 'flex', justifyContent: 'center', gap: '0.5rem', marginBottom: '1.5rem', flexWrap: 'wrap' }}>
            <span className="part-badge">HoTT</span>
            <span className="part-badge">Cubical Agda</span>
            <span className="part-badge">Condensed Mathematics</span>
            <span className="part-badge">Formal Verification</span>
          </div>
          <h1 style={{
            fontSize: 'clamp(2rem, 5vw, 3.5rem)',
            fontWeight: 700,
            marginBottom: '1.25rem',
            fontFamily: 'var(--font-crimson)',
            lineHeight: 1.2,
          }}>
            <span className="gradient-text">Volume IV</span>
            <br />
            <span style={{ color: 'var(--text)' }}>From Formulation to Formal Proof</span>
          </h1>
          <p style={{
            fontSize: 'clamp(1rem, 2vw, 1.2rem)',
            color: 'var(--text-muted)',
            maxWidth: '680px',
            margin: '0 auto 2rem',
            lineHeight: 1.7,
          }}>
            The HoTT-Riemann Hypothesis programme advances from informal formulation to machine-checked
            formal proof. Volume IV targets OQ1 (coinductive ζ(2k)), OQ3 (directed univalence), and OQ5
            (analytic Langlands topos), alongside three cross-cutting infrastructure papers.
          </p>
          <div style={{ display: 'flex', justifyContent: 'center', gap: '1rem', flexWrap: 'wrap' }}>
            <Link href="/papers/synthesis/" className="btn-primary">
              <svg aria-hidden="true" focusable="false" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/>
                <path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/>
              </svg>
              Read Synthesis
            </Link>
            <a href="/pdf/synthesis.pdf" className="btn-secondary" target="_blank" rel="noopener noreferrer">
              <svg aria-hidden="true" focusable="false" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
                <polyline points="7 10 12 15 17 10"/>
                <line x1="12" y1="15" x2="12" y2="3"/>
              </svg>
              Download PDF
            </a>
          </div>
          <div style={{ display: 'flex', justifyContent: 'center', gap: '2.5rem', marginTop: '2.5rem', flexWrap: 'wrap' }}>
            {[
              { value: '7', label: 'Papers' },
              { value: '3', label: 'Primary Targets' },
              { value: '3', label: 'Infrastructure' },
              { value: '157+', label: 'Total Pages' },
            ].map(({ value, label }) => (
              <div key={label} style={{ textAlign: 'center' }}>
                <div style={{ fontSize: '2rem', fontWeight: 700, color: 'var(--accent-secondary)', fontFamily: 'var(--font-jetbrains)' }}>
                  {value}
                </div>
                <div style={{ fontSize: '0.875rem', color: 'var(--text-dim)', textTransform: 'uppercase', letterSpacing: '0.06em' }}>
                  {label}
                </div>
              </div>
            ))}
          </div>
        </div>
      </section>

      <section style={{ maxWidth: '1280px', margin: '0 auto', padding: '3rem 1.5rem 2rem' }}>
        <div style={{ marginBottom: '2rem' }}>
          <h2 style={{
            fontWeight: 600,
            color: 'var(--text-muted)',
            textTransform: 'uppercase',
            letterSpacing: '0.08em',
            fontFamily: 'var(--font-jetbrains)',
            fontSize: '0.875rem',
            marginBottom: '0.375rem',
          }}>
            Primary Research Targets
          </h2>
          <p style={{ color: 'var(--text-dim)', fontSize: '0.875rem' }}>
            OQ1, OQ3, and OQ5 — the three open questions from Volume III now advanced toward formal proof
          </p>
        </div>
        <div style={{
          display: 'grid',
          gridTemplateColumns: 'repeat(auto-fill, minmax(min(100%, 340px), 1fr))',
          gap: '1.5rem',
        }}>
          {primaryPapers.map(paper => (
            <PaperCard key={paper.slug} paper={paper} />
          ))}
        </div>
      </section>

      <section style={{ maxWidth: '1280px', margin: '0 auto', padding: '1rem 1.5rem 2rem' }}>
        <div style={{ marginBottom: '2rem' }}>
          <h2 style={{
            fontWeight: 600,
            color: 'var(--text-muted)',
            textTransform: 'uppercase',
            letterSpacing: '0.08em',
            fontFamily: 'var(--font-jetbrains)',
            fontSize: '0.875rem',
            marginBottom: '0.375rem',
          }}>
            Cross-Cutting Infrastructure
          </h2>
          <p style={{ color: 'var(--text-dim)', fontSize: '0.875rem' }}>
            Three infrastructure papers enabling the primary research targets
          </p>
        </div>
        <div style={{
          display: 'grid',
          gridTemplateColumns: 'repeat(auto-fill, minmax(min(100%, 340px), 1fr))',
          gap: '1.5rem',
        }}>
          {infraPapers.map(paper => (
            <PaperCard key={paper.slug} paper={paper} isInfra />
          ))}
        </div>
      </section>

      {synthesisPaper && (
        <section style={{ maxWidth: '1280px', margin: '0 auto', padding: '1rem 1.5rem 4rem' }}>
          <div style={{ marginBottom: '2rem' }}>
            <h2 style={{
              fontWeight: 600,
              color: 'var(--text-muted)',
              textTransform: 'uppercase',
              letterSpacing: '0.08em',
              fontFamily: 'var(--font-jetbrains)',
              fontSize: '0.875rem',
              marginBottom: '0.375rem',
            }}>
              Volume Synthesis
            </h2>
          </div>
          <div style={{
            background: 'var(--surface)',
            border: '1px solid var(--border)',
            borderRadius: '16px',
            overflow: 'hidden',
            display: 'flex',
            flexDirection: 'row' as const,
            gap: 0,
          }}
            className="synthesis-card"
          >
            <div style={{ position: 'relative', width: '220px', flexShrink: 0, minHeight: '200px' }}>
              <Image
                src={synthesisPaper.image}
                alt={synthesisPaper.title}
                fill
                style={{ objectFit: 'cover' }}
              />
            </div>
            <div style={{ padding: '2rem', flex: 1 }}>
              <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', marginBottom: '0.75rem' }}>
                <span className="part-badge" style={{ background: 'rgba(6, 182, 212, 0.15)', color: 'var(--accent-secondary)', borderColor: 'rgba(6, 182, 212, 0.3)' }}>
                  {synthesisPaper.part}
                </span>
                <span style={{ color: 'var(--text-dim)', fontSize: '0.875rem' }}>{synthesisPaper.pages} pages</span>
              </div>
              <h3 style={{ fontSize: '1.5rem', fontWeight: 700, fontFamily: 'var(--font-crimson)', marginBottom: '0.75rem', lineHeight: 1.3 }}>
                {synthesisPaper.title}
              </h3>
              <p style={{ color: 'var(--text-muted)', fontSize: '0.9375rem', lineHeight: 1.7, marginBottom: '1.25rem' }}>
                {synthesisPaper.abstract}
              </p>
              <div style={{ display: 'flex', gap: '0.75rem', flexWrap: 'wrap' as const }}>
                <Link href={`/papers/${synthesisPaper.slug}/`} className="btn-primary">
                  Read Paper
                </Link>
                <a href={`/pdf/${synthesisPaper.slug}.pdf`} className="btn-secondary" target="_blank" rel="noopener noreferrer">
                  Download PDF
                </a>
              </div>
            </div>
          </div>
        </section>
      )}

      <style>{`
        @media (max-width: 640px) {
          .synthesis-card {
            flex-direction: column !important;
          }
          .synthesis-card > div:first-child {
            width: 100% !important;
            height: 200px !important;
          }
        }
      `}</style>
    </div>
  );
}

interface Paper {
  slug: string;
  title: string;
  shortTitle: string;
  part: string;
  partNum: number;
  abstract: string;
  pages: number;
  hasCode: boolean;
  category: string;
  image: string;
}

function PaperCard({ paper, isInfra = false }: { paper: Paper; isInfra?: boolean }) {
  return (
    <article className="paper-card" style={{ display: 'flex', flexDirection: 'column' }}>
      <div style={{ position: 'relative', height: '180px', overflow: 'hidden' }}>
        <Image
          src={paper.image}
          alt={paper.title}
          fill
          style={{ objectFit: 'cover', objectPosition: 'top' }}
        />
        <div style={{
          position: 'absolute',
          inset: 0,
          background: 'linear-gradient(to bottom, transparent 40%, var(--surface) 100%)',
        }} />
        <div style={{ position: 'absolute', top: '0.75rem', left: '0.75rem' }}>
          <span className="part-badge" style={isInfra ? {
            background: 'rgba(16, 185, 129, 0.15)',
            color: '#34d399',
            borderColor: 'rgba(16, 185, 129, 0.3)',
          } : {}}>
            {paper.part}
          </span>
        </div>
      </div>

      <div style={{ padding: '1.25rem', display: 'flex', flexDirection: 'column', flex: 1 }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '0.5rem', marginBottom: '0.625rem' }}>
          <span style={{
            fontFamily: 'var(--font-jetbrains)',
            fontSize: '0.875rem',
            color: 'var(--text-dim)',
            textTransform: 'uppercase',
            letterSpacing: '0.06em',
          }}>
            {paper.category}
          </span>
          {paper.hasCode && (
            <span style={{
              fontFamily: 'var(--font-jetbrains)',
              fontSize: '0.875rem',
              color: 'var(--success)',
              border: '1px solid rgba(16, 185, 129, 0.3)',
              borderRadius: '3px',
              padding: '0.05rem 0.375rem',
            }}>
              code
            </span>
          )}
          <span style={{ marginLeft: 'auto', color: 'var(--text-dim)', fontSize: '0.875rem' }}>
            {paper.pages}p
          </span>
        </div>

        <h3 style={{
          fontSize: '1.0625rem',
          fontWeight: 600,
          fontFamily: 'var(--font-crimson)',
          lineHeight: 1.35,
          marginBottom: '0.625rem',
          color: 'var(--text)',
        }}>
          {paper.title}
        </h3>

        <p style={{
          color: 'var(--text-muted)',
          fontSize: '0.875rem',
          lineHeight: 1.6,
          flex: 1,
          marginBottom: '1rem',
          display: '-webkit-box',
          WebkitLineClamp: 3,
          WebkitBoxOrient: 'vertical',
          overflow: 'hidden',
        } as React.CSSProperties}>
          {paper.abstract}
        </p>

        <div style={{ display: 'flex', gap: '0.625rem' }}>
          <Link href={`/papers/${paper.slug}/`} className="btn-primary" style={{ flex: 1, justifyContent: 'center' }}>
            Read
          </Link>
          <a href={`/pdf/${paper.slug}.pdf`} className="btn-secondary" target="_blank" rel="noopener noreferrer"
          >
            PDF
          </a>
        </div>
      </div>
    </article>
  );
}
