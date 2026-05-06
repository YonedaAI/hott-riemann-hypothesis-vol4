import katex from 'katex';

// Custom macros extracted from all papers/latex/*.tex preambles
// Plus base macros for common math notation
const MACROS: Record<string, string> = {
  // Base macros
  '\\slashed': '\\not{#1}',
  '\\bra': '\\langle #1 |',
  '\\ket': '| #1 \\rangle',
  '\\braket': '\\langle #1 | #2 \\rangle',
  '\\Hom': '\\operatorname{Hom}',
  '\\Tr': '\\operatorname{Tr}',
  '\\Lan': '\\operatorname{Lan}',
  '\\Ran': '\\operatorname{Ran}',

  // oq1-cubical-zeta macros
  '\\N': '\\mathbb{N}',
  '\\Z': '\\mathbb{Z}',
  '\\Q': '\\mathbb{Q}',
  '\\R': '\\mathbb{R}',
  '\\Rc': '\\mathbb{R}_c',
  '\\nuF': '\\nu F_b',
  '\\Pzeta': 'P_{\\zeta(2k)}',
  '\\Ppi': 'P_{\\pi}',
  '\\bisim': '\\sim',
  '\\id': '\\mathrm{id}',
  '\\isContr': '\\mathsf{isContr}',
  '\\isProp': '\\mathsf{isProp}',
  '\\isSet': '\\mathsf{isSet}',
  '\\Type': '\\mathcal{U}',

  // oq3-directed-univalence macros
  '\\U': '\\mathcal{U}',
  '\\Cat': '\\mathsf{Cat}',
  '\\Set': '\\mathsf{Set}',
  '\\Spc': '\\mathsf{Spc}',
  '\\Grpd': '\\mathsf{Grpd}',
  '\\Fun': '\\mathsf{Fun}',
  '\\Functor': '\\mathsf{Functor}',
  '\\Id': '\\mathsf{Id}',
  '\\refl': '\\mathsf{refl}',
  '\\ua': '\\mathsf{ua}',
  '\\dua': '\\mathsf{dua}',
  '\\idtoeqv': '\\mathsf{idtoeqv}',
  '\\funtohom': '\\mathsf{funtohom}',
  '\\homtofun': '\\mathsf{homtofun}',
  '\\eqv': '\\simeq',
  '\\op': '\\mathrm{op}',
  '\\isSegal': '\\mathsf{isSegal}',
  '\\isRezk': '\\mathsf{isRezk}',
  '\\isDisc': '\\mathsf{isDiscrete}',
  '\\disc': '\\mathsf{disc}',
  '\\Disc': '\\mathsf{Disc}',
  '\\Triv': '\\mathsf{Triv}',
  '\\STT': '\\mathbf{STT}',
  '\\TTT': '\\mathbf{TTT}',
  '\\HoTT': '\\mathbf{HoTT}',
  '\\rzk': '\\mathsf{rzk}',
  '\\twoI': '\\mathbf{2}',
  '\\inv': '^{-1}',
  '\\into': '\\hookrightarrow',
  '\\seg': '\\Lambda',
  '\\Seg': '\\mathsf{Seg}',
  '\\Rezk': '\\mathsf{Rezk}',
  '\\Cov': '\\mathsf{Cov}',
  '\\CSS': '\\mathsf{CSS}',

  // oq5-langlands-topos macros
  '\\C': '\\mathbb{C}',
  '\\F': '\\mathbb{F}',
  '\\Qp': '\\mathbb{Q}_p',
  '\\Zp': '\\mathbb{Z}_p',
  '\\Aut': '\\mathrm{Aut}',
  '\\GL': '\\mathrm{GL}',
  '\\Sm': '\\mathrm{Sm}',
  '\\Cond': '\\mathrm{Cond}',
  '\\Pyk': '\\mathrm{Pyk}',
  '\\Path': '\\mathsf{Path}',
  '\\Topos': '\\mathcal{E}',
  '\\autom': '\\mathrm{aut}',
  '\\ad': '\\mathrm{ad}',
  '\\Primes': '\\mathrm{Primes}',
  '\\FinPrimes': '\\mathrm{FinPrimes}',
  '\\Cusp': '\\mathrm{Cusp}',
  '\\Lprof': '\\mathrm{Lprof}',
  '\\LCond': '\\mathrm{LCond}',
  '\\Ext': '\\mathrm{ExtrDisc}',
  '\\Anima': '\\mathrm{An}',
  '\\Sh': '\\mathrm{Sh}',
  '\\Bun': '\\mathrm{Bun}',
  '\\Spec': '\\mathrm{Spec}',
  '\\TT': '\\mathsf{TT}',
  '\\AAA': '\\mathbb{A}',

  // infra-cauchy-reals macros
  '\\Qpos': '\\mathbb{Q}^{+}',
  '\\close': '\\sim_{#1}',
  '\\rat': '\\mathsf{rat}',
  '\\rclim': '\\mathsf{lim}',
  '\\eq': '\\mathsf{eq}',

  // synthesis macros
  '\\filepath': '\\texttt{#1}',
};

/**
 * Pre-render all math in an HTML string using KaTeX at build time.
 * Handles \[...\], $$...$$, \(...\), $...$ delimiters.
 * Returns HTML with KaTeX-rendered math spans.
 */
export function renderMath(html: string): string {
  const protectedBlocks: string[] = [];
  let result = protectCodeBlocks(html, protectedBlocks);

  // 1. Replace display math: \[...\]
  result = result.replace(/\\\[([\s\S]*?)\\\]/g, (_, tex) => {
    return renderTex(tex, true);
  });

  // 2. Replace display math: $$...$$
  result = result.replace(/\$\$([\s\S]*?)\$\$/g, (_, tex) => {
    return renderTex(tex, true);
  });

  // 3. Replace inline math: \(...\)
  result = result.replace(/\\\(([\s\S]*?)\\\)/g, (_, tex) => {
    return renderTex(tex, false);
  });

  // 4. Replace inline math: $...$  (careful to not double-process)
  // Only match single $ not preceded/followed by another $
  result = result.replace(/(?<!\$)\$(?!\$)((?:[^$\\]|\\[\s\S])*?)(?<!\$)\$(?!\$)/g, (_, tex) => {
    // Skip if it looks like a price or other non-math usage
    if (!tex.trim()) return `$${tex}$`;
    return renderTex(tex, false);
  });

  return restoreCodeBlocks(stripTexAnnotations(result), protectedBlocks);
}

function renderTex(tex: string, displayMode: boolean): string {
  const decodedTex = normalizeTex(decodeMathEntities(tex)).trim();

  if (/\\begin\{tikzcd\}/.test(decodedTex)) {
    return '<div class="math-diagram" role="img" aria-label="Commutative diagram">Commutative diagram</div>';
  }

  try {
    return katex.renderToString(decodedTex, {
      displayMode,
      throwOnError: true,
      strict: false,
      trust: true,
      macros: { ...MACROS },
    });
  } catch {
    return '<span class="math-error" aria-label="Math rendering failed">Math rendering failed</span>';
  }
}

function decodeMathEntities(tex: string): string {
  return tex
    .replace(/&amp;/g, '&')
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'")
    .replace(/&nbsp;/g, ' ')
    .replace(/[‘’]/g, "'");
}

function normalizeTex(tex: string): string {
  return tex
    .replace(/\\begin\{equation\*?\}/g, '')
    .replace(/\\end\{equation\*?\}/g, '')
    .replace(/\\label\{[^}]*\}/g, '')
    .replace(/\\Cref\{[^}]*\}/g, 'ref')
    .replace(/\\cref\{[^}]*\}/g, 'ref')
    .replace(/\\ref\{[^}]*\}/g, 'ref');
}

function protectCodeBlocks(html: string, blocks: string[]): string {
  return html.replace(/<(pre|code)\b[^>]*>[\s\S]*?<\/\1>/gi, (block) => {
    const token = `@@PROTECTED_CODE_BLOCK_${blocks.length}@@`;
    blocks.push(block);
    return token;
  });
}

function restoreCodeBlocks(html: string, blocks: string[]): string {
  return html.replace(/@@PROTECTED_CODE_BLOCK_(\d+)@@/g, (_, index) => blocks[Number(index)] || '');
}

function stripTexAnnotations(html: string): string {
  return html.replace(
    /<annotation encoding="application\/x-tex">[\s\S]*?<\/annotation>/g,
    ''
  );
}
