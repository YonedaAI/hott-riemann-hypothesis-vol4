import type { Metadata } from 'next';
import { Crimson_Pro, JetBrains_Mono, Inter } from 'next/font/google';
import './globals.css';
import Link from 'next/link';
import { absoluteUrl, SITE_URL } from '../lib/site';

const crimsonPro = Crimson_Pro({
  subsets: ['latin'],
  weight: ['400', '600', '700'],
  variable: '--font-crimson',
  display: 'swap',
});

const jetbrainsMono = JetBrains_Mono({
  subsets: ['latin'],
  weight: ['400', '500'],
  variable: '--font-jetbrains',
  display: 'swap',
});

const inter = Inter({
  subsets: ['latin'],
  weight: ['400', '500', '600'],
  variable: '--font-inter',
  display: 'swap',
});

const defaultOgImage = absoluteUrl('/og/og-default.png');

export const metadata: Metadata = {
  metadataBase: new URL(SITE_URL),
  title: {
    default: 'Volume IV — From Formulation to Formal Proof',
    template: '%s | HoTT-Riemann Vol IV',
  },
  description:
    'Volume IV of the HoTT-Riemann Hypothesis programme: formally proving OQ1, OQ3, and OQ5 using Cubical Agda, HoTT, and condensed mathematics.',
  openGraph: {
    type: 'website',
    siteName: 'HoTT-Riemann Hypothesis Volume IV',
    images: [{ url: defaultOgImage, width: 1200, height: 630 }],
  },
  twitter: {
    card: 'summary_large_image',
    images: [defaultOgImage],
  },
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en" className={`${crimsonPro.variable} ${jetbrainsMono.variable} ${inter.variable}`}>
      <body style={{ backgroundColor: 'var(--bg)', color: 'var(--text)' }}>
        <header className="site-header">
          <div style={{ maxWidth: '1280px', margin: '0 auto', padding: '0 1.5rem', display: 'flex', alignItems: 'center', justifyContent: 'space-between', minHeight: '64px' }}>
            <Link href="/" style={{ textDecoration: 'none', display: 'flex', alignItems: 'center', gap: '0.75rem' }}>
              <div style={{
                width: '32px',
                height: '32px',
                background: 'linear-gradient(135deg, var(--accent) 0%, var(--accent-secondary) 100%)',
                borderRadius: '6px',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                fontSize: '16px',
                flexShrink: 0,
              }}>
                <svg aria-hidden="true" focusable="false" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="2">
                  <path d="M12 2L2 7l10 5 10-5-10-5z"/>
                  <path d="M2 17l10 5 10-5"/>
                  <path d="M2 12l10 5 10-5"/>
                </svg>
              </div>
              <div>
                <div style={{ fontSize: '0.875rem', color: 'var(--text-dim)', lineHeight: 1.2, fontFamily: 'var(--font-jetbrains)', letterSpacing: '0.06em' }}>
                  HoTT-Riemann Hypothesis
                </div>
                <div style={{ fontSize: '0.9375rem', fontWeight: 600, color: 'var(--text)', lineHeight: 1.3, fontFamily: 'var(--font-crimson)' }}>
                  Volume IV
                </div>
              </div>
            </Link>
            <nav aria-label="Primary" style={{ display: 'flex', alignItems: 'center', gap: '1rem' }}>
              <Link href="/" className="nav-link">
                Papers
              </Link>
              <a
                href="https://github.com/YonedaAI/hott-riemann-hypothesis-vol4"
                target="_blank"
                rel="noopener noreferrer"
                style={{ color: 'var(--text-muted)', fontSize: '0.875rem', textDecoration: 'none', display: 'flex', alignItems: 'center', gap: '0.375rem', minHeight: '44px' }}
              >
                <svg aria-hidden="true" focusable="false" width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 1.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/>
                </svg>
                GitHub
              </a>
            </nav>
          </div>
        </header>

        <main>{children}</main>

        <footer style={{
          borderTop: '1px solid var(--border)',
          marginTop: '4rem',
          padding: '2rem 1.5rem',
          textAlign: 'center',
        }}>
          <div style={{ maxWidth: '1280px', margin: '0 auto' }}>
            <p style={{ color: 'var(--text-dim)', fontSize: '0.875rem', marginBottom: '0.5rem' }}>
              <span style={{ color: 'var(--text-muted)' }}>HoTT-Riemann Hypothesis Programme</span>
              {' — '}
              Volume IV: From Formulation to Formal Proof
            </p>
            <p style={{ color: 'var(--text-dim)', fontSize: '0.875rem' }}>
              Matthew Long &amp;{' '}
              <a href="https://github.com/YonedaAI" target="_blank" rel="noopener noreferrer"
                style={{ color: 'var(--accent-secondary)', textDecoration: 'none' }}>
                YonedaAI Research Collective
              </a>
              {' · '}
              <a href="https://github.com/YonedaAI/hott-riemann-hypothesis-vol4" target="_blank" rel="noopener noreferrer"
                style={{ color: 'var(--text-dim)', textDecoration: 'none' }}>
                Source
              </a>
            </p>
          </div>
        </footer>
      </body>
    </html>
  );
}
