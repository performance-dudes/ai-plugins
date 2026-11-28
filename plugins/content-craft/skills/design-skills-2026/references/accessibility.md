# Accessibility: WCAG Baseline and Inclusive Design

Purpose: WCAG POUR checklist, inclusive-design checklist, accessible nav/form/focus markup.

## WCAG 2.2 AA Compliance (Baseline Standard)

WCAG 2.2 is the current W3C Recommendation and builds on 2.1 (SC 4.1.1 Parsing is obsolete there); it adds, among others, SC 2.5.8 Target Size (Minimum, 24x24 CSS px). Source: https://www.w3.org/TR/WCAG22/ (checked 2026-11-28)

**Perceivable: Users can see/hear content**
- Text contrast minimum 4.5:1 (AA), 7:1 (AAA)
- Images have descriptive alt text
- Color not sole means of communication (icons/labels too)
- No seizure-inducing animations (flashing <3 times/second)

**Operable: Users can navigate with keyboard**
- All interactive elements keyboard accessible (Tab, Enter, Space, Arrow keys)
- Focus indicators clearly visible (not hidden by CSS)
- No keyboard traps (users can tab back out)
- Skip-to-main-content links for power users

**Understandable: Content is clear**
- Language specified (lang="en")
- Headings create logical structure (h1 → h2 → h3, no skipping)
- Form labels explicitly associated (`<label for="id">`)
- Instructions clear, error messages specific

**Robust: Works with assistive tech**
- Valid semantic HTML (nav, main, article, aside)
- ARIA attributes where semantic HTML insufficient
- Screen reader testing (NVDA, JAWS, VoiceOver)
- No automated testing substitutes for human QA

## Inclusive Design Checklist

- [ ] High contrast: 4.5:1 for normal text, 3:1 for large/buttons
- [ ] Keyboard navigation: Tab through all interactive elements
- [ ] Focus indicators: Visible outline at all times
- [ ] Alt text: Descriptive, not redundant ("image of X" not "image")
- [ ] Form labels: `<label>` tags linked to inputs
- [ ] Headings: Logical hierarchy, h1 appears once
- [ ] Color combinations: Test with colorblind simulator
- [ ] Motion: Respect `prefers-reduced-motion` media query
- [ ] Text sizing: Allow up to 200% zoom without layout breaking
- [ ] Touch targets: 44×44px (Apple HIG default; 48×48px Material); never below 24×24px (WCAG 2.2 SC 2.5.8, AA)

## Implementation Example

```html
<!-- Good: Semantic + accessible -->
<nav aria-label="Main navigation">
  <ul>
    <li><a href="/" class="active" aria-current="page">Home</a></li>
    <li><a href="/about">About</a></li>
  </ul>
</nav>

<!-- Form with labels -->
<form>
  <label for="email">Email Address</label>
  <input id="email" type="email" required aria-describedby="email-hint">
  <span id="email-hint">We'll never share your email</span>
  
  <button type="submit">Subscribe</button>
</form>

<!-- Focus styles (don't remove!) -->
<style>
  button:focus-visible,
  input:focus-visible,
  a:focus-visible {
    outline: 3px solid #0284C7;
    outline-offset: 2px;
  }
  
  /* Respect motion preferences */
  @media (prefers-reduced-motion: reduce) {
    * {
      animation-duration: 0.01ms !important;
      transition-duration: 0.01ms !important;
    }
  }
</style>
```
