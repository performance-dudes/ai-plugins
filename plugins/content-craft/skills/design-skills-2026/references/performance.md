# Performance and Sustainability

Purpose: Core Web Vitals thresholds, picture/srcset, lazy loading, sustainable CSS.

## Contents

- [Core Web Vitals (2026 Must-Haves)](#core-web-vitals-2026-must-haves)
- [Image Optimization](#image-optimization)
- [Lazy Loading](#lazy-loading)
- [Sustainable Web Design](#sustainable-web-design)

## Core Web Vitals (2026 Must-Haves)

**Largest Contentful Paint (LCP) < 2.5s**
- Cache critical resources (CSS, fonts)
- Lazy load images (loading="lazy")
- Use next-gen formats (WebP, AVIF)
- Minimize JavaScript

**Interaction to Next Paint (INP) < 200ms**
- Break long JavaScript tasks into chunks
- Debounce/throttle event handlers
- Use `requestAnimationFrame` for visual updates
- Minimize DOM operations

**Cumulative Layout Shift (CLS) < 0.1**
- Set image/video dimensions upfront
- Avoid injecting content above fold
- Use CSS `contain` for layout boundaries
- Preload web fonts to prevent FOUT (Flash of Unstyled Text)

## Image Optimization

```html
<!-- Modern image delivery -->
<picture>
  <!-- AVIF: 30% smaller than WebP -->
  <source srcset="image.avif" type="image/avif" />
  
  <!-- WebP: 25% smaller than JPEG -->
  <source srcset="image.webp" type="image/webp" />
  
  <!-- Fallback -->
  <img 
    src="image.jpg" 
    alt="Descriptive alt text"
    width="400"
    height="300"
    loading="lazy"
    decoding="async"
  />
</picture>

<style>
  img {
    max-width: 100%;
    height: auto;
    display: block;  /* Prevents inline spacing */
  }
</style>
```

**Image Size Breakpoints:**
```html
<!-- Responsive images for different screen sizes -->
<img 
  srcset="
    image-320w.jpg 320w,
    image-640w.jpg 640w,
    image-960w.jpg 960w,
    image-1280w.jpg 1280w
  "
  sizes="
    (max-width: 640px) 100vw,
    (max-width: 1024px) 80vw,
    1200px
  "
  src="image-960w.jpg"
  alt="Description"
/>
```

## Lazy Loading

```html
<!-- Native lazy loading -->
<img src="image.jpg" loading="lazy" alt="Description" />

<!-- Lazy load iframes (videos, maps) -->
<iframe src="https://youtube.com/embed/..." loading="lazy"></iframe>

<!-- Intersection Observer API (advanced) -->
<div class="lazy-section" data-src="heavy-content.html">
  <!-- Loaded on demand -->
</div>

<script>
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        // Load content
        observer.unobserve(entry.target);
      }
    });
  });
  
  document.querySelectorAll('.lazy-section').forEach(el => {
    observer.observe(el);
  });
</script>
```

## Sustainable Web Design

**Principles:**
- Minimize data transfer (lighter pages = lower energy consumption)
- Use system fonts (no external font requests)
- Efficient code (minify CSS/JS, tree-shake unused code)
- Dark mode option (OLED displays consume less power)

```css
/* System font stack (no external requests) */
body {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 
               Roboto, 'Helvetica Neue', Arial, sans-serif;
}

/* Dark mode: lower brightness = less energy on OLED */
@media (prefers-color-scheme: dark) {
  body {
    background: #0F172A;  /* Near-black, not pure black for OLED */
    color: #F1F5F9;
  }
}

/* Efficient animations (GPU-accelerated) */
.element {
  animation: slide 300ms ease;
}

@keyframes slide {
  from {
    transform: translateX(-100%);  /* GPU-accelerated */
  }
  to {
    transform: translateX(0);
  }
}

/* Don't animate these (triggers repaints) */
/* Avoid: left, right, width, height, background-position */
```
