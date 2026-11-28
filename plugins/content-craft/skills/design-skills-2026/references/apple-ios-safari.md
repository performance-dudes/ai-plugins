# iPhone, iPad, Safari and In-App Browsers (WebKit)

Purpose: rules, values and pitfalls for pages that must work on iPhone and iPad in Safari and
in in-app browsers (LinkedIn, Instagram, Facebook) without zoom glitches. Every rule carries
its source and the date it was checked. Browser versions come from MDN browser-compat-data
(BCD) 8.1.11, read 2026-11-28; at that date iOS Safari 27.2 is current and 27.3 is in beta.

Every iOS browser and every in-app browser on iOS renders with WebKit, so a WebKit rule here
applies to Chrome and Firefox on iOS too, unless a row says otherwise.

Evidence levels: **primary** (Apple, WebKit, W3C, MDN, BCD) · **community** (developer
reports, reproducible but not documented by Apple). Community rows say so.

## Contents

- [Viewport meta and zoom](#viewport-meta-and-zoom)
- [Text size and Dynamic Type](#text-size-and-dynamic-type)
- [Touch targets](#touch-targets)
- [Safe areas: notch, Dynamic Island, home indicator](#safe-areas-notch-dynamic-island-home-indicator)
- [Viewport height and the address bar](#viewport-height-and-the-address-bar)
- [On-screen keyboard](#on-screen-keyboard)
- [Form inputs: keyboard type, autofill, native pickers](#form-inputs-keyboard-type-autofill-native-pickers)
- [Hover, active, tap highlight, tap delay](#hover-active-tap-highlight-tap-delay)
- [Scrolling](#scrolling)
- [Animation, filters, blend modes](#animation-filters-blend-modes)
- [Fonts](#fonts)
- [Color, dark mode, toolbar tint](#color-dark-mode-toolbar-tint)
- [In-app browsers (LinkedIn, Instagram, Facebook)](#in-app-browsers-linkedin-instagram-facebook)
- [Link previews (Open Graph) for LinkedIn](#link-previews-open-graph-for-linkedin)
- [Testing](#testing)
- [Checklist before going live on iOS](#checklist-before-going-live-on-ios)

## Viewport meta and zoom

**Rule: one viewport tag, no zoom limits.**

```html
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
```

- Never set `user-scalable=no` or `maximum-scale=1`. Blocking zoom fails WCAG 2.2 SC 1.4.4
  Resize Text (AA): text must scale to 200 % without loss of content or function. MDN adds that
  best practice is to allow 5x zoom.
  Source: https://www.w3.org/WAI/WCAG22/Understanding/resize-text.html ·
  https://developer.mozilla.org/docs/Web/HTML/Reference/Elements/meta/name/viewport (2026-11-28)
- Pitfall: Safari on iOS 10+ lets users pinch-zoom "on every page" and ignores the limit, but
  **WKWebView respects `user-scalable=no` by default** unless the app sets
  `ignoresViewportScaleLimits`. In the LinkedIn or Instagram in-app browser the zoom block can
  therefore still lock users out. Android browsers honour it as well.
  Source: https://webkit.org/blog/7367/new-interaction-behaviors-in-ios-10/ ·
  iOS 10 beta 6 release note quoted at https://developer.apple.com/forums/thread/50711 (2026-11-28)
- `width=device-width` also removes the 350 ms double-tap delay (see
  [tap delay](#hover-active-tap-highlight-tap-delay)).

**Rule: inputs at least 16 px computed font size, so Safari does not auto-zoom on focus.**

```css
input, select, textarea, [contenteditable] { font-size: max(16px, 1rem); }
```

- iOS Safari and WKWebView zoom the page when a field with a computed `font-size` below 16 px
  gets focus, and do not zoom back out on blur. macOS Safari does not. The iOS Simulator
  reproduces it. Evidence: community (not documented by Apple).
  Source: https://thingsthemselves.com/no-input-zoom-in-safari-on-iphone-the-pixel-perfect-way/ ·
  https://github.com/heroui-inc/heroui/issues/5326 (2026-11-28)
- Pitfall: `transform: scale()` on a 16 px field changes the rendered size; reports disagree on
  whether it still triggers the zoom. Test on a device before shipping a scaled field.
- Pitfall: Tailwind `text-sm` (14 px) on an input triggers the zoom; `text-base` (16 px) does
  not. Labels and hints may stay small, only the focused control counts.
- Do not "fix" the zoom with `maximum-scale=1`: it works in Safari only because Safari ignores
  the limit for pinch, and it blocks zoom in WKWebView and on Android (rule above).

## Text size and Dynamic Type

**Rule: body text 16 px or larger, never below Apple's 11 pt floor.** Apple HIG lists iOS and
iPadOS text at **17 pt default, 11 pt minimum**, and asks apps to let text grow to at least 200 %.
Source: https://developer.apple.com/design/human-interface-guidelines/accessibility (2026-11-28)

**Rule: stop iOS text inflation in landscape, but keep user scaling.**

```css
html { -webkit-text-size-adjust: 100%; text-size-adjust: 100%; }
```

- iOS Safari supports only the prefixed `-webkit-text-size-adjust` (BCD: prefix since iOS 1;
  unprefixed: no). Use `100%`, never `none`: `none` disables the inflation algorithm entirely.
  Source: https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/text-size-adjust (2026-11-28)

**Rule: opt in to Dynamic Type only for app-like UI, via the system font keywords.**

```css
body { font: -apple-system-body; }           /* follows the iOS text-size setting */
h1   { font: -apple-system-headline; }
/* also: -apple-system-subheadline, -caption1, -caption2, -footnote, -short-body ... */
```

- The `font` shorthand sets family, size and weight from the user's Dynamic Type setting. It is
  WebKit-only, so set a normal `font-size` first as fallback for other engines.
  Source: https://webkit.org/blog/3709/using-the-system-font-in-web-content/ (2026-11-28)
- `env(preferred-text-scale)` and `<meta name="text-scale">` are Chromium-only (BCD: iOS Safari
  no). Do not rely on them for iOS.

## Touch targets

**Rule: 44x44 pt for every touch control; 24x24 CSS px is the legal floor.**

| Standard | Value | Level |
|---|---|---|
| Apple HIG, iOS/iPadOS | **44x44 pt default**, 28x28 pt minimum | design guideline |
| Apple HIG spacing | about 12 pt padding around bezelled elements, about 24 pt around elements without bezel | design guideline |
| WCAG 2.2 SC 2.5.8 Target Size (Minimum) | **24x24 CSS px**, or 24 px spacing circle, five exceptions | AA |
| WCAG 2.2 SC 2.5.5 Target Size (Enhanced) | 44x44 CSS px | AAA |
| Material Design (Android) | 48x48 dp | design guideline |

With `width=device-width, initial-scale=1` one CSS px maps to one iOS point (Playwright's
`iPhone 17` profile: 402 CSS px wide at `deviceScaleFactor: 3`), so
`min-height: 44px; min-width: 44px` meets the HIG default.

```css
.tap { min-width: 44px; min-height: 44px; }
.icon-btn { padding: 10px; }            /* 24 px glyph + 2x10 px = 44 px hit area */
```

- Pitfall: two 44 px targets flush against each other still cause mis-taps; keep the HIG
  spacing.

Source: https://developer.apple.com/design/human-interface-guidelines/accessibility ·
https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html ·
https://www.w3.org/WAI/WCAG22/Understanding/target-size-enhanced.html (2026-11-28)

## Safe areas: notch, Dynamic Island, home indicator

**Rule: `viewport-fit=cover` plus `env(safe-area-inset-*)` padding on every edge-touching element.**

```css
.header     { padding-top: max(12px, env(safe-area-inset-top)); }
.bottom-bar { padding-bottom: max(12px, env(safe-area-inset-bottom)); }   /* home indicator */
.page       { padding-left:  max(16px, env(safe-area-inset-left));
              padding-right: max(16px, env(safe-area-inset-right)); }     /* landscape notch */
```

- Without `viewport-fit=cover` Safari letterboxes the page and insets are 0. With it, content
  runs under the notch or Dynamic Island and the home indicator until padded.
- Use `max()` so the inset never removes your normal padding on devices without a cutout.
- Support: `viewport-fit` iOS 11, `env(safe-area-inset-*)` iOS 11.3; iOS 11.0 to 11.2 only
  know the removed `constant()` spelling (BCD).

Source: https://webkit.org/blog/7929/designing-websites-for-iphone-x/ ·
https://developer.mozilla.org/docs/Web/HTML/Reference/Elements/meta/name/viewport#viewport-fit (2026-11-28)

## Viewport height and the address bar

**Rule: full-height sections use `100svh` (or `100dvh`), with `100vh` as fallback.**

```css
.hero { min-height: 100vh; min-height: 100svh; }   /* fits with toolbars visible */
.app  { height: 100vh; height: 100dvh; }           /* tracks the toolbars, re-lays out on scroll */
```

| Unit | Means | Use for |
|---|---|---|
| `svh` | smallest viewport, toolbars shown | hero, above-the-fold content that must be fully visible |
| `lvh` | largest viewport, toolbars hidden | backgrounds that must never show a gap |
| `dvh` | current viewport, changes while scrolling | app shells, fixed full-screen layers |
| `vh` | on iOS behaves like `lvh` | fallback only |

- Pitfall: `100vh` is taller than the visible area while Safari's toolbars are shown, so bottom
  buttons sit under the toolbar. Pitfall: `dvh` causes re-layout while the toolbar animates;
  prefer `svh` for content sections.
- Support: `svh`/`lvh`/`dvh` iOS 15.4 (BCD).

Source: https://webkit.org/blog/12445/new-webkit-features-in-safari-15-4/ ·
https://web.dev/articles/viewport-units (2026-11-28)

## On-screen keyboard

**Rule: the iOS keyboard overlays the page and resizes only the visual viewport.** Layout
viewport, `vh`/`svh`/`dvh` and `position: fixed; bottom: 0` do not move. A fixed bottom bar
ends up behind the keyboard. Chrome on Android adopted the same default in Chrome 108.
Source: https://bugs.webkit.org/show_bug.cgi?id=259770 ·
https://developer.chrome.com/blog/viewport-resize-behavior (2026-11-28)

**Rule: position keyboard-aware elements from the VisualViewport API** (iOS 13+, BCD).

```js
const vv = window.visualViewport;
function placeComposer() {
  const hidden = window.innerHeight - vv.height - vv.offsetTop;   // keyboard + offset
  composer.style.transform = `translateY(${-Math.max(0, hidden)}px)`;
}
vv.addEventListener('resize', placeComposer);
vv.addEventListener('scroll', placeComposer);
```

- Recompute on every `resize` and `scroll`; never cache the height.
- Pitfall (iOS 26, community): after the keyboard closes, `visualViewport.offsetTop` can stay
  non-zero and fixed headers or footers end up misplaced, in Safari and WKWebView. Reset the
  transform on `focusout` and re-check `offsetTop`.
  Source: https://developer.apple.com/forums/thread/800125 ·
  https://developer.apple.com/forums/thread/800154 (2026-11-28)
- Pitfall: `position: sticky` inside a scroller behaves like the fixed case: it sticks to the
  layout viewport, not above the keyboard.

**Status of the declarative alternatives (2026-11-28):**

| Feature | iOS Safari | Note |
|---|---|---|
| `<meta name="viewport" content="..., interactive-widget=resizes-content">` | **27.3 beta only**, not in a shipping release | values `resizes-visual` (default), `resizes-content`, `overlays-content`; Chrome Android 108+ |
| `navigator.virtualKeyboard`, `env(keyboard-inset-*)`, `virtualkeyboardpolicy` | no | Chromium only |

Ship the VisualViewport code; add `interactive-widget` as progressive enhancement once 27.3 is
released, and keep the JS for older iOS and for WKWebView apps on older iOS.
Source: https://developer.apple.com/documentation/safari-release-notes/safari-27_3-release-notes ·
https://github.com/mdn/browser-compat-data/issues/31252 ·
https://developer.mozilla.org/docs/Web/API/VirtualKeyboard (2026-11-28)

## Form inputs: keyboard type, autofill, native pickers

**Rule: pick the keyboard with `type` + `inputmode`, the return key with `enterkeyhint`, and
let autofill work with `autocomplete`.**

```html
<input type="email" autocomplete="email" autocapitalize="none" autocorrect="off"
       enterkeyhint="next" spellcheck="false">
<input type="tel" autocomplete="tel" enterkeyhint="next">
<input inputmode="numeric" pattern="[0-9]*" autocomplete="one-time-code" enterkeyhint="done">
<input type="search" enterkeyhint="search">
<input inputmode="decimal" autocomplete="transaction-amount">
```

| Attribute | iOS Safari since (BCD) | Note |
|---|---|---|
| `inputmode` | 12.2 | `none` works from iOS 13 |
| `enterkeyhint` | 13.4 | values `enter done go next previous search send` |
| `autocapitalize` | 10.3 (partial from 5) | no effect on `contenteditable` |
| `autocorrect` | 14.5 | `on`/`off` |
| `autocomplete="one-time-code"` | n/a | lets iOS offer the SMS code above the keyboard |

- Pitfall: `type="number"` on iOS lets users type non-digits and then reports `value` as an
  empty string (BCD note). For IDs, PINs, card numbers and postcodes use `type="text"
  inputmode="numeric"` instead.
- `type="date"` opens the native wheel/calendar picker (iOS 5+). Pitfall: on Safari
  `datetime-local` shows a date picker but no time picker, by design (WebKit bug 261744).
  Style the closed field yourself; the picker itself cannot be styled.
- Autofill: style with `:autofill` (unprefixed iOS 15+, `:-webkit-autofill` before). Keep text
  contrast at 4.5:1 on the autofill background.
- Placeholder text falls under WCAG 1.4.3 (4.5:1). Never use the placeholder as the only label.
- `field-sizing: content` for auto-growing textareas: iOS 26.2+ (BCD); keep a JS fallback.

Source: https://developer.mozilla.org/docs/Web/HTML/Reference/Global_attributes/inputmode ·
https://developer.mozilla.org/docs/Web/HTML/Reference/Global_attributes/enterkeyhint ·
https://developer.mozilla.org/docs/Web/HTML/Reference/Elements/input/number ·
https://developer.mozilla.org/docs/Web/CSS/Reference/Selectors/:autofill ·
https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html (2026-11-28)

## Hover, active, tap highlight, tap delay

**Rule: hover effects only behind `@media (hover: hover) and (pointer: fine)`.**

```css
@media (hover: hover) and (pointer: fine) {
  .card:hover { transform: translateY(-4px); }
}
.card:active { transform: scale(0.98); }   /* touch feedback for everyone */
```

- Pitfall: iOS sends `mouseover` on tap. If the page content changes on that event (a hover
  menu opens), WebKit stops the event sequence and the `click` never fires: the user needs a
  second tap. Never hide the only path to a link behind hover.
  Source: https://developer.apple.com/library/archive/documentation/AppleApplications/Reference/SafariWebContent/HandlingEvents/HandlingEvents.html ·
  https://developer.mozilla.org/docs/Web/CSS/Reference/At-rules/@media/hover (2026-11-28)
- `:active` on iOS: applies only when a touch listener exists. Add one passive listener
  (`document.addEventListener('touchstart', () => {}, {passive: true})`). Evidence: community,
  origin is Apple's archived Safari Web Content Guide.
  Source: https://itznotabug.dev/blog/safari-and-the-active-pseudo-class (2026-11-28)
- Tap highlight: `-webkit-tap-highlight-color: transparent;` removes the grey flash. Only remove
  it when your own `:active` style replaces it, otherwise touch users get no feedback.
  Non-standard, iOS 4+.
  Source: https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/-webkit-tap-highlight-color (2026-11-28)
- 350 ms tap delay: gone with `width=device-width` at initial scale. For elements that must be
  fast at any zoom (game buttons, steppers) add `touch-action: manipulation` (disables
  double-tap zoom on that element only). Never `touch-action: none` on large areas: it kills
  scrolling and pinch.
  Source: https://webkit.org/blog/5610/more-responsive-tapping-on-ios/ ·
  https://webkit.org/blog/7367/new-interaction-behaviors-in-ios-10/ (2026-11-28)
- `-webkit-touch-callout: none` suppresses the long-press menu on links and images (iOS only).
  Use it on app-like controls, not on content images people may want to save.

## Scrolling

**Rule: `overscroll-behavior: contain` on modals, drawers and chat panes.**

```css
.drawer { overflow-y: auto; overscroll-behavior: contain; }
```

- iOS Safari 16+ (BCD partial): no effect on a container without scrollable overflow. The page
  behind a short modal still scrolls; lock it with `body { overflow: hidden; }` while open.
- Rubber-band bounce of the whole page cannot be switched off reliably on iOS; design the
  page background to tolerate it (set `html` and `body` background colours).
- Scroll snap: `scroll-snap-type: x mandatory` + `scroll-snap-align: start` (iOS 11+
  unprefixed). Prefer `proximity` for long content, `mandatory` traps users between snaps.
- **`-webkit-overflow-scrolling: touch` is obsolete**: since iOS 13 every `overflow: scroll`
  element gets accelerated momentum scrolling; the property is a no-op. Remove it.

Source: https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/overscroll-behavior ·
https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/scroll-snap-type ·
https://webkit.org/blog/9674/new-webkit-features-in-safari-13/ (2026-11-28)

## Animation, filters, blend modes

**Rule: animate only `transform` and `opacity` (also `filter`).** WebKit runs these on the
compositor; Safari 27.3 extends accelerated time-based animations to `transform`, individual
transform properties, `opacity` and `filter`. Animating `top`, `width`, `height` or `box-shadow`
forces layout or paint on every frame.
Source: https://developer.apple.com/documentation/safari-release-notes/safari-27_3-release-notes (2026-11-28)

- `will-change: transform` only on the element about to animate, removed afterwards. Each
  promoted layer costs GPU memory, which iPhones run out of first.
- `prefers-reduced-motion: reduce` (iOS 10.3+) is set by Settings > Accessibility > Motion >
  Reduce Motion. Replace parallax, slides and zooms with fades.

**Rule: `backdrop-filter` with prefix and fallback.**

```css
.glass {
  background: rgb(255 255 255 / 0.85);                 /* fallback, readable without blur */
}
@supports ((backdrop-filter: blur(1px)) or (-webkit-backdrop-filter: blur(1px))) {
  .glass {
    background: rgb(255 255 255 / 0.55);
    -webkit-backdrop-filter: blur(16px) saturate(180%);
    backdrop-filter: blur(16px) saturate(180%);
  }
}
```

- Prefixed from iOS 9, unprefixed from iOS 18 (BCD). Keep the prefix while iOS 17 and older
  are in your audience.
- Known WebKit bugs: backdrop blur vanished with `overflow: hidden` on parent and element
  (bug 205019); backdrop filter removed the border when element and parent both had
  `overflow: hidden` and a border radius (bug 328836, fixed in WebKit main, check which Safari
  ships it). Test glass panels with rounded clipping on a device.
  Source: https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/backdrop-filter ·
  https://bugs.webkit.org/show_bug.cgi?id=205019 ·
  https://github.com/web-platform-tests/wpt/pull/64839 (2026-11-28)
- `mix-blend-mode` (iOS 8+) and large `filter` areas are paint-heavy; keep them off scrolling
  full-screen layers and check frame rate in Web Inspector.

## Fonts

**Rule: system stack first, it renders San Francisco on Apple devices with zero download.**

```css
font-family: system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
/* rounded SF: ui-rounded (iOS 13.4+); monospace SF Mono: ui-monospace */
```

- `system-ui` iOS 11+, `-apple-system` iOS 9+ (BCD, alternative name). Do not reference
  "San Francisco" or "SF Pro" by name; the font is not licensed for web embedding and the
  keywords select the right optical size automatically.
  Source: https://webkit.org/blog/3709/using-the-system-font-in-web-content/ ·
  https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/font-family (2026-11-28)
- Web fonts: `font-display: swap` (iOS 11.3+) and size-adjusted fallbacks
  (`font-size-adjust`, iOS 16.4+) against layout shift.
- Variable fonts: `font-variation-settings` iOS 11+ (BCD). One variable file usually replaces
  three or more static weights; prefer `font-weight` over raw `wght` settings.

## Color, dark mode, toolbar tint

**Rule: declare `color-scheme` and give `html`/`body` an explicit background.**

```html
<meta name="color-scheme" content="light dark">
```
```css
:root { color-scheme: light dark; }
@media (prefers-color-scheme: dark) { :root { --bg: #0f172a; --fg: #f1f5f9; } }
html, body { background: var(--bg, #fff); color: var(--fg, #0f172a); }
```

- Safari 27.3 (beta) adds **Adaptive Dark Mode**: it auto-darkens bright pages without native
  dark mode. Opt out with `color-scheme: only light`; better, ship a real dark theme.
  Source: https://developer.apple.com/documentation/safari-release-notes/safari-27_3-release-notes (2026-11-28)
- **`<meta name="theme-color">` no longer tints Safari's bars since Safari 26** (iOS and macOS);
  it is used only for installed web apps. The bar tint comes from the `html`/`body` background
  or from a fixed or sticky element that touches the top or bottom edge. Pitfall: a fixed
  banner or cookie bar at the edge recolours the toolbar.
  Source: https://developer.mozilla.org/docs/Web/HTML/Reference/Elements/meta/name/theme-color ·
  https://bugs.webkit.org/show_bug.cgi?id=301756 ·
  https://arpit.blog/articles/2025/11/safari-drops-support-theme-color/ (2026-11-28)

**Rule: Display-P3 for vivid brand colours, always with an sRGB fallback.**

```css
:root { --brand: rgb(0 200 120); }
@supports (color: color(display-p3 1 1 1)) {
  :root { --brand: color(display-p3 0 0.8 0.45); }
}
@media (color-gamut: p3) { /* extra-saturated accents only here */ }
```

- `color(display-p3 ...)` iOS 10.3+ (full `color()` iOS 15), `oklch()` iOS 15.4+ (BCD).
  Check contrast on the sRGB fallback; it is what most non-Apple screens show.
  Source: https://webkit.org/blog/10042/wide-gamut-color-in-css-with-display-p3/ (2026-11-28)

## In-app browsers (LinkedIn, Instagram, Facebook)

Links tapped in the LinkedIn, Instagram or Facebook apps open in the app's own browser, not in
Safari. Instagram and Facebook use a custom WKWebView browser; LinkedIn opens its own in-app
browser too (its WebKit container type is not publicly documented; treat it as WKWebView).
The user agent contains tokens such as `Instagram`, `FBAN`/`FBAV` and `LinkedInApp`.
Source: https://krausefx.com/blog/ios-privacy-instagram-and-facebook-can-track-anything-you-do-on-any-website-in-their-in-app-browser ·
https://hackernoon.com/how-to-detect-instagram-facebook-and-tiktok-in-app-browsers (2026-11-28)

| Difference to Safari | Consequence | Source |
|---|---|---|
| **Service workers unavailable** in WKWebView unless the app opts into App-Bound Domains (max 10) or holds the Web Browser entitlement | no offline cache, no web push; page must work without SW | BCD `api.ServiceWorker` webview_ios note |
| **Notifications / Push API absent** (`webview_ios`: no) | never gate content on a permission prompt | BCD `api.Notification`, `api.PushManager` |
| **`window.open()` and `target="_blank"` do nothing** unless the app implements `WKUIDelegate createWebViewWith`; otherwise it returns `nil` | payment, OAuth and share pop-ups fail; open them in the same tab | BCD `api.Window.open` note · https://developer.apple.com/documentation/webkit/wkuidelegate/webview(_:createwebviewwith:for:windowfeatures:) |
| **Storage is the app's, not Safari's**: separate cookies and `localStorage`; the app may use a non-persistent data store that is wiped | users are logged out vs. Safari; never rely on storage surviving a session | https://developer.apple.com/documentation/webkit/wkwebsitedatastore |
| **Downloads** need app support (`WKDownload`, iOS 14.5+) | file downloads and `<a download>` may silently fail; offer "open in Safari" | https://developer.apple.com/documentation/webkit/wkdownload |
| **Zoom block honoured** (`user-scalable=no` works in WKWebView) | never ship a zoom block | see [Viewport meta and zoom](#viewport-meta-and-zoom) |
| **Host app can inject JavaScript** into every page (Instagram/Facebook do) | treat forms in in-app browsers as observed; offer "open in browser" for login and payment | krausefx (above) |
| **Universal Links often load as web pages** instead of opening the target app | deep links need a web fallback | https://linkrunner.io/blog/universal-links-app-links-break-in-app-browsers (community) |

**Rules for pages shared on social media:**
- Same-tab navigation for OAuth, payment and checkout; no pop-up windows.
- No feature behind a service worker, push permission or `localStorage` persistence.
- Detect the in-app browser via UA and show a small "open in Safari" hint for login, payment
  and file downloads (users reach Safari via the app's "..." menu).
- Test the share link once inside each app on a real iPhone; the Simulator has no LinkedIn app.

## Link previews (Open Graph) for LinkedIn

**Rule: server-rendered OG tags, image 1200x627 px (1.91:1), max 5 MB.**

```html
<meta property="og:title" content="...">
<meta property="og:description" content="...">
<meta property="og:url" content="https://example.com/page">
<meta property="og:image" content="https://example.com/og/page-1200x627.jpg">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="627">
```

- LinkedIn's help page states: max file size 5 MB, minimum 1200 (w) x 627 (h) px, ratio 1.91:1.
  Source: https://www.linkedin.com/help/linkedin/answer/a521928 (2026-11-28)
- Tags must be in the HTML response; LinkedIn's scraper does not run JavaScript (community
  consensus). Serve JPEG or PNG over HTTPS.
- LinkedIn caches previews (community reports: about 7 days). After changing tags, re-scrape in
  **Post Inspector** (https://www.linkedin.com/post-inspector/), which shows the last scrape and
  requests a new one. Posts already published keep their old card.

## Testing

**Rule: Playwright WebKit with device profiles for CI, a real iPhone before go-live.**

```ts
import { devices } from '@playwright/test';
export default { projects: [
  { name: 'iPhone 15', use: { ...devices['iPhone 15'] } },     // also iPhone 16/17, 17e
  { name: 'iPad',      use: { ...devices['iPad (gen 11)'] } },
  { name: 'iPhone 15 landscape', use: { ...devices['iPhone 15 landscape'] } },
]};
```

- Playwright 1.65 ships profiles for iPhone 15 to iPhone 17 Pro Max (plus `landscape`) and
  iPads; they set user agent, viewport, `deviceScaleFactor` (3 on iPhones, 2 to 2.5 on
  iPads), `isMobile` and `hasTouch`.
- Limits of emulation: Playwright's WebKit is built from WebKit main, often ahead of shipping
  Safari, and is not iOS. It does not show the iOS toolbars, the on-screen keyboard, safe-area
  insets, input auto-zoom, rubber-band scrolling, Dynamic Type or in-app browser behaviour.
  Run WebKit on macOS for the closest-to-Safari result.
  Source: https://playwright.dev/docs/emulation · https://playwright.dev/docs/browsers (2026-11-28)
- Xcode iOS Simulator: real Mobile Safari with keyboard, safe areas and input auto-zoom; no
  third-party apps such as LinkedIn.
- Real device: Settings > Apps > Safari > Advanced > Web Inspector on, connect by cable, then
  in macOS Safari Develop menu > device > page. Inspects Safari, the Simulator and only those
  WKWebViews whose app marks them inspectable; in-app browsers of LinkedIn or Instagram are
  usually not, so debug the page in Safari and verify in the app by eye.
  Source: https://developer.apple.com/documentation/safari-developer-tools/inspecting-ios (2026-11-28)

## Checklist before going live on iOS

- [ ] Viewport tag `width=device-width, initial-scale=1, viewport-fit=cover`, no
      `user-scalable=no`, no `maximum-scale`
- [ ] All inputs, selects and textareas compute to `font-size` >= 16 px
- [ ] `-webkit-text-size-adjust: 100%` on `html`
- [ ] Touch controls >= 44x44 px, spacing between adjacent targets
- [ ] Header, bottom bar and side padding use `max(<padding>, env(safe-area-inset-*))`
- [ ] Full-height sections `100vh` fallback, then `100svh`/`100dvh`
- [ ] Fixed bottom bars and chat composers tested with the keyboard open (VisualViewport code)
- [ ] Hover effects inside `@media (hover: hover) and (pointer: fine)`; no hover-only menus
- [ ] `:active` feedback present wherever the tap highlight is removed
- [ ] `inputmode`, `enterkeyhint`, `autocomplete` on every field; no `type="number"` for codes
- [ ] Modals use `overscroll-behavior: contain` and lock body scroll
- [ ] No `-webkit-overflow-scrolling`; animations on `transform`/`opacity` only;
      `prefers-reduced-motion` honoured
- [ ] `backdrop-filter` with `-webkit-` prefix, `@supports` and opaque fallback
- [ ] `color-scheme` declared, `html`/`body` background set, toolbar tint checked with every
      fixed edge element (cookie banner)
- [ ] Shared links: OG tags server-rendered, image 1200x627, re-scraped in Post Inspector
- [ ] Opened once inside the LinkedIn and Instagram apps: login, payment, downloads, same-tab
      flows, no service-worker dependency
- [ ] Playwright WebKit `iPhone 15` + iPad profiles green; one pass on a real iPhone with Web
      Inspector
