export const SITE_URL = process.env.VERCEL_PROJECT_PRODUCTION_URL
  ? `https://${process.env.VERCEL_PROJECT_PRODUCTION_URL}`
  : process.env.NEXT_PUBLIC_SITE_URL || 'https://hott-riemann-hypothesis-vol4.vercel.app';

export function absoluteUrl(path: string): string {
  return new URL(path, SITE_URL).toString();
}
