interface Heading {
  id: string;
  text: string;
  level: number;
}

/**
 * Extract h2 and h3 headings from an HTML string.
 * Returns array of { id, text, level } for use in TOC sidebar.
 */
export function extractHeadings(html: string): Heading[] {
  const headings: Heading[] = [];
  const regex = /<h([23])[^>]*\bid="([^"]+)"[^>]*>([\s\S]*?)<\/h[23]>/gi;
  let match;
  while ((match = regex.exec(html)) !== null) {
    const level = parseInt(match[1], 10);
    const id = match[2];
    // Strip inner HTML tags and section number spans from display text
    const rawText = stripAriaHiddenSpans(match[3])
      .replace(/<span class="header-section-number">[^<]*<\/span>/g, '')
      .replace(/<[^>]+>/g, '')
      .replace(/&amp;/g, '&')
      .replace(/&lt;/g, '<')
      .replace(/&gt;/g, '>')
      .replace(/&quot;/g, '"')
      .replace(/&#39;/g, "'")
      .replace(/\s+/g, ' ')
      .trim();
    if (id && rawText) {
      headings.push({ id, text: rawText, level });
    }
  }
  return headings;
}

function stripAriaHiddenSpans(html: string): string {
  let result = html;
  const startPattern = /<span\b[^>]*aria-hidden="true"[^>]*>/i;
  let startMatch = startPattern.exec(result);

  while (startMatch) {
    const start = startMatch.index;
    let cursor = start + startMatch[0].length;
    let depth = 1;

    while (depth > 0) {
      const nextOpen = result.slice(cursor).search(/<span\b[^>]*>/i);
      const nextClose = result.slice(cursor).search(/<\/span>/i);

      if (nextClose === -1) {
        cursor = result.length;
        break;
      }

      if (nextOpen !== -1 && nextOpen < nextClose) {
        depth += 1;
        cursor += nextOpen + result.slice(cursor + nextOpen).match(/<span\b[^>]*>/i)![0].length;
      } else {
        depth -= 1;
        cursor += nextClose + '</span>'.length;
      }
    }

    result = result.slice(0, start) + result.slice(cursor);
    startMatch = startPattern.exec(result);
  }

  return result;
}
