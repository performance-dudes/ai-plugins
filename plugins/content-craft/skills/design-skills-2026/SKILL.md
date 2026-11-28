---
name: design-skills-2026
description: >-
  Production design rules for responsive, mobile-first websites that also run flawlessly on
  iPhone and iPad, in mobile Safari and in in-app browsers (LinkedIn, Instagram, Facebook
  WKWebView). Covers WCAG 2.2 AA accessibility, Core Web Vitals, color and contrast,
  typography, buttons, layout, motion, mobile navigation and forms, components, onboarding UI, plus sourced iOS/WebKit specifics such as input auto-zoom (16 px),
  pinch-zoom, 44 pt touch targets, safe areas (notch, Dynamic Island, home indicator),
  100vh vs dvh/svh, on-screen keyboard and VisualViewport, hover on touch, backdrop-filter
  prefixes, Dark Mode and theme-color, Open Graph previews for LinkedIn, Playwright WebKit
  testing. Use when building or reviewing a web page, UI component or mobile CSS, or when the user mentions iPhone, iPad, iOS, Safari, mobile Safari,
  WebKit, WKWebView, in-app browser, LinkedIn browser, Instagram browser, auto-zoom, zoom on
  focus, safe-area, notch, dvh, responsive design, accessibility, WCAG or Core Web Vitals.
---

# Design Skills 2026: Responsive, Accessible, iOS-proof

Entry point and index. Hard rules below apply to every page; detail, CSS and sources live in
`references/`, one file per topic. Read only the reference the task needs.

## When to load which reference

| Task | Read |
|---|---|
| Page must work on iPhone/iPad, in Safari or in the LinkedIn/Instagram/Facebook app | [references/apple-ios-safari.md](references/apple-ios-safari.md): viewport, zoom, safe areas, keyboard, forms, hover, in-app browsers, OG previews, testing, go-live checklist; every rule with source and date |
| Palette, CTA colour, contrast-checked hex pairs | [references/color.md](references/color.md): 60/30/10 roles, complementary pairs per industry, WCAG-checked combinations |
| Accessibility audit or markup | [references/accessibility.md](references/accessibility.md): POUR checklist, inclusive-design checklist, nav/form/focus markup |
| Type scale, font stack, line length | [references/typography.md](references/typography.md): scale, weights, line length/height, heading hierarchy |
| Buttons and their states | [references/buttons.md](references/buttons.md): primary/secondary/tertiary/danger/success CSS, sizes, icon buttons, toggle a11y |
| Grids and page layout | [references/layout.md](references/layout.md): breakpoints, fluid grid, cards, bento, sidebar, container queries |
| Animation and micro-interactions | [references/motion.md](references/motion.md): when to animate, micro-interaction CSS, reduced-motion patterns |
| Touch sizing, mobile nav, mobile forms | [references/mobile.md](references/mobile.md): touch targets, touch accuracy by region, bottom nav, hamburger, form markup |
| Load speed, images, sustainability | [references/performance.md](references/performance.md): Core Web Vitals, `picture`/`srcset`, lazy loading, efficient CSS |
| Alert, badge, modal | [references/components.md](references/components.md): copy-paste components with `<dialog>` |
| Signup, activation, checklist, empty state, permission ask | [references/onboarding-ui-patterns.md](references/onboarding-ui-patterns.md): eight onboarding UI patterns with code and evidence |

Search instead of reading whole files, e.g. `rg -n "keyboard" references/apple-ios-safari.md`.

## IMPORTANT: iOS and Safari hard rules

Each rule is detailed and sourced in [references/apple-ios-safari.md](references/apple-ios-safari.md).

1. **Inputs compute to `font-size` >= 16 px.** Below 16 px iOS Safari and WKWebView zoom the
   page on focus and stay zoomed: `input, select, textarea { font-size: max(16px, 1rem); }`.
2. **Never block zoom.** Viewport tag exactly
   `width=device-width, initial-scale=1, viewport-fit=cover`; no `user-scalable=no`, no
   `maximum-scale` (WCAG 1.4.4). Safari ignores the block, but WKWebView in-app browsers and
   Android honour it.
3. **Touch targets 44x44 px** (Apple HIG default; HIG minimum 28 pt, WCAG 2.2 SC 2.5.8 floor
   24x24 CSS px), with spacing between neighbours.
4. **Safe areas:** with `viewport-fit=cover`, pad edge-touching bars with
   `max(<normal padding>, env(safe-area-inset-top|bottom|left|right))`.
5. **Full-height = `100vh` fallback, then `100svh`** (content) or `100dvh` (app shell); plain
   `100vh` hides content under Safari's toolbar.
6. **Keyboard overlays the page on iOS**; fixed bottom bars need VisualViewport code.
   `interactive-widget` is only in Safari 27.3 beta (checked 2026-11-28).
7. **Hover only behind `@media (hover: hover) and (pointer: fine)`**; every hover effect has an
   `:active` or always-visible equivalent; no hover-only menus.
8. **Prefixes and fallbacks:** `-webkit-backdrop-filter` next to `backdrop-filter` inside
   `@supports` with an opaque fallback; `-webkit-text-size-adjust: 100%` (never `none`);
   drop `-webkit-overflow-scrolling` (no-op since iOS 13).

In-app browsers (LinkedIn, Instagram, Facebook) also lack service workers and push, ignore
`window.open`/`target="_blank"` unless the app handles it, and keep storage apart from Safari:
same-tab flows only, and test the shared link inside each app.

## General hard rules

| Area | Rule |
|---|---|
| Contrast | Text 4.5:1 (AA), 7:1 (AAA); large text and UI components 3:1 |
| Colour | Never the only carrier of meaning: add icon, label or pattern |
| Focus | `:focus-visible` outline always visible (e.g. `3px solid`, `outline-offset: 2px`); never `outline: none` without replacement |
| Keyboard | Every control reachable by Tab, operable by Enter/Space, no keyboard traps |
| Motion | Honour `prefers-reduced-motion`; nothing flashes more than 3 times per second; animate `transform`/`opacity` only |
| Text | Body >= 16 px, line height 1.5-1.6 (headings 1.2-1.3), line length 50-75 characters (`max-width: 65ch`), zoom to 200 % without breakage |
| Structure | One `h1`, no skipped heading levels, semantic landmarks (`nav`, `main`, `article`), every input has a `<label>` |
| Speed | Load under 2 s as target, 3 s at most; LCP < 2.5 s, INP < 200 ms, CLS < 0.1 |
| Images | Explicit `width`/`height`, AVIF/WebP with fallback, `loading="lazy"` below the fold |
| Density | 4-5 key points per section at most; whitespace is a design tool |
| Palette | 60 % dominant, 30 % secondary, 10 % complementary accent for CTAs |
| Mobile | Over 60 % of traffic is mobile: design at the smallest breakpoint first, scale up |

## Onboarding and conversion UI

Onboarding flows carry a new user through their first 60 seconds. Evidence from Mobbin's
study of 1,460 onboarding flows across 986 apps:

- **Mural**: persistent 6-step checklist instead of a popup tour, **+10% week-1 retention**
- **House**: one signup form split across several screens, **+15% conversion**
- **Headspace**: multi-intent goal selection, **+10% free-trial conversion**
- **Grammarly**: pricing plans tailored to quiz answers, **+20% plan upgrades**

Read [references/onboarding-ui-patterns.md](references/onboarding-ui-patterns.md) when
building or auditing any of these:

| Pattern | When to use |
|---|---|
| Tooltips & microcopy as teaching devices | Domain-specific concepts; replaces frontloaded tutorials |
| Live form validation | Password rules, username availability, anything with discoverable rules |
| Multi-step form layout | Any form with more than 5 fields; preserves perceived progress |
| Empty-state nudges | Replace pop-up tours after onboarding completes |
| Persistent onboarding checklist | 3-7 setup tasks; survives dismissal so users return later |
| Permission-prime screen | Always before a native permission API call ("Maybe later" rule) |
| Loader-as-delight | Any sync operation over 300 ms |
| Mascots & micro-celebrations | Long flows (more than 20 screens) that need emotional touchpoints |

This skill covers the UI **execution** only. The strategy layer (whether to use a pattern at
all, aha-moment framework, paywall placement, persuasion, decision matrices) lives in the
**conversion skill (sales plugin)**. Use both for a full flow.

## Ship checklist

Before shipping any website:

- [ ] Mobile-first responsive layout, checked at 320 px, 390-402 px, tablet and desktop
- [ ] WCAG 2.2 AA: contrast 4.5:1, keyboard navigation, visible focus, labelled inputs
- [ ] Complementary accent colour reserved for the primary CTA
- [ ] Button states: primary, secondary, danger, hover/active/focus/disabled
- [ ] Touch targets 44x44 px with spacing
- [ ] LCP < 2.5 s, INP < 200 ms, CLS < 0.1; total load < 3 s on slow networks
- [ ] Images AVIF/WebP, lazy-loaded, responsive `srcset`/`sizes`, dimensions set
- [ ] System font stack or minimal web-font weights with `font-display: swap`
- [ ] `prefers-reduced-motion` respected; no distracting or auto-playing media
- [ ] Dark mode via `prefers-color-scheme` and `color-scheme`
- [ ] Semantic HTML: headings, `nav`, `main`, `article`, form labels
- [ ] Colour combinations tested with a colour-blindness simulator
- [ ] Inputs have labels, `autocomplete`, `inputmode`
- [ ] iOS go-live checklist passed: end of [references/apple-ios-safari.md](references/apple-ios-safari.md)

For onboarding flows, additionally:

- [ ] Aha-moment reachable in fewer than 3 steps from the first signed-in screen (or no onboarding)
- [ ] Forms with more than 5 fields split into steps with a progress indicator
- [ ] Live validation on rule-bearing fields (password, email, username), never submit-then-error
- [ ] Permission asks primed by a custom screen; "Maybe later" does NOT call the native API
- [ ] Empty states carry inline nudges, not pop-up tours
- [ ] Long flows (more than 20 screens) use loader-as-delight and re-state value along the way
- [ ] Persistent checklist stays reachable after dismissal (server-side state, not localStorage)

## Tools

| Purpose | Tool |
|---|---|
| WCAG 2.2 quick reference | https://www.w3.org/WAI/WCAG22/quickref/ |
| Contrast check | https://webaim.org/resources/contrastchecker/ · https://contrast-grid.elytradesign.com/ |
| Colour blindness simulation | https://www.color-blindness.com/coblis-color-blindness-simulator/ |
| Performance | https://pagespeed.web.dev/ · https://www.webpagetest.org/ · Lighthouse in Chrome DevTools |
| Browser support | MDN browser-compat-data, https://caniuse.com/ |
| iOS testing | Playwright WebKit device profiles, Xcode Simulator, Safari Web Inspector (see apple-ios-safari.md) |
| LinkedIn link preview | https://www.linkedin.com/post-inspector/ |
| Design systems for reference | https://material.io/ · https://tailwindcss.com/ · https://ant.design/ |
| Palette generators | https://color.adobe.com/ · https://coolors.co/ |
