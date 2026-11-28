# Typography and Readability

Purpose: Type scale, system font stack, weights, line length/height, heading hierarchy.

## Font Sizing Scale (2026 Standard)

```css
/* Tailwind-style type scale (hand-tuned steps, not a strict ratio) */
--font-xs:   0.75rem   /* 12px */
--font-sm:   0.875rem  /* 14px */
--font-base: 1rem      /* 16px */
--font-lg:   1.125rem  /* 18px */
--font-xl:   1.25rem   /* 20px */
--font-2xl:  1.5rem    /* 24px */
--font-3xl:  1.875rem  /* 30px */
--font-4xl:  2.25rem   /* 36px */
--font-5xl:  3rem      /* 48px */
```

**Mobile First (breakpoint: 640px+):**
- Headings can increase 1-2 sizes on desktop
- Body text stays consistent (16px min for legibility)
- Line height: 1.5–1.6 for body, 1.2–1.3 for headings

## Font Selection & Weight

**System Font Stack (fastest, most accessible):**
```css
font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 
             Roboto, 'Helvetica Neue', Arial, sans-serif;
```

**Weight Hierarchy:**
- `400` (Normal): Body text, default state
- `500` (Medium): Labels, UI text, subtle emphasis
- `600` (Semibold): Section headings, strong emphasis
- `700` (Bold): Page titles, call-outs

**Variable Fonts (if custom fonts required):**
- Load only necessary weights (400, 600, 700)
- Use `font-display: swap` for non-blocking render
- Compress via `font-subset` (Latin only, not all Unicode)

## Line Length & Spacing

**Optimal Readability:**
- Line length: 50–75 characters (ideal: 66)
- Line height: 1.5–1.6 (body), 1.2–1.3 (headings)
- Paragraph spacing: 1–1.5× line-height below paragraph
- Letter spacing: negative for large headings (-0.02em, as in the code below; tighter = more impact); positive (+0.02em to +0.05em) only for small all-caps labels

```css
body {
  font-size: 1rem;      /* 16px */
  line-height: 1.6;     /* 25.6px */
  letter-spacing: 0;
  max-width: 65ch;      /* ~65 characters */
}

h2 {
  font-size: 1.875rem;
  line-height: 1.2;
  letter-spacing: -0.02em;  /* Tighter for larger text */
}
```

## Text Hierarchy Best Practices

1. **Single H1 per page** (main topic)
2. **H2 for sections** (max 3–4 per page)
3. **H3 for subsections** (support content)
4. **Limit hierarchy depth** (H1 → H2 → H3 typically, avoid deeper)
5. **Pair with visual cues**: Color, weight, size (not size alone)

**Anti-pattern:**
```html
<!-- ✗ Only relying on size for hierarchy -->
<span style="font-size: 2em;">Important Section</span>
<p>Content...</p>

<!-- ✓ Semantic + styled -->
<h2>Important Section</h2>
<p>Content...</p>
```
