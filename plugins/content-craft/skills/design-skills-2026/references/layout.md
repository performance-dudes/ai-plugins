# Responsive Layout Patterns

Purpose: Breakpoints, fluid grid, cards, bento grid, sidebar layout, container queries.

## Contents

- [Mobile-First Breakpoint System](#mobile-first-breakpoint-system)
- [Fluid Grid System (CSS Grid)](#fluid-grid-system-css-grid)
- [Card-Based Layouts (Battle-Tested Pattern)](#card-based-layouts-battle-tested-pattern)
- [Bento Grid (2026 Trend)](#bento-grid-2026-trend)
- [Sidebar + Main Content Layout](#sidebar--main-content-layout)
- [Container Query Pattern (Modern)](#container-query-pattern-modern)

## Mobile-First Breakpoint System

```css
/* Mobile-first: design for small screens first */
/* Default: <= 640px (mobile) */

/* Small: 640px–768px (landscape phone, tablet) */
@media (min-width: 640px) {
  /* Adjust for tablet */
}

/* Medium: 768px–1024px (tablet) */
@media (min-width: 768px) {
  /* Adjust for larger tablet */
}

/* Large: 1024px–1280px (desktop) */
@media (min-width: 1024px) {
  /* Adjust for desktop */
}

/* Extra large: 1280px+ (large desktop, cinema displays) */
@media (min-width: 1280px) {
  /* Full-width layouts */
}
```

## Fluid Grid System (CSS Grid)

```html
<!-- Hero: single column mobile, 2 columns desktop -->
<section class="grid-hero">
  <div class="hero-text">
    <h1>Responsive Heading</h1>
    <p>Adapts beautifully on all screens</p>
  </div>
  <div class="hero-image">
    <img src="image.webp" alt="Hero image" />
  </div>
</section>

<style>
  .grid-hero {
    display: grid;
    gap: 2rem;
    align-items: center;
  }
  
  /* Mobile: single column */
  @media (max-width: 768px) {
    .grid-hero {
      grid-template-columns: 1fr;
    }
  }
  
  /* Desktop: two equal columns */
  @media (min-width: 768px) {
    .grid-hero {
      grid-template-columns: 1fr 1fr;
    }
  }
  
  /* Large desktop: 60/40 split */
  @media (min-width: 1024px) {
    .grid-hero {
      grid-template-columns: 1.5fr 1fr;
      max-width: 1200px;
      margin: 0 auto;
    }
  }
</style>
```

## Card-Based Layouts (Battle-Tested Pattern)

```html
<section class="cards">
  <article class="card">
    <img src="image.jpg" alt="Card image" class="card-image" />
    <div class="card-body">
      <h3>Card Title</h3>
      <p>Card description with key information</p>
      <a href="#" class="btn btn-primary">Learn More</a>
    </div>
  </article>
</section>

<style>
  .cards {
    display: grid;
    gap: 1.5rem;
    padding: 1rem;
  }
  
  /* Mobile: 1 column */
  @media (max-width: 640px) {
    .cards {
      grid-template-columns: 1fr;
    }
  }
  
  /* Tablet: 2 columns */
  @media (min-width: 640px) {
    .cards {
      grid-template-columns: repeat(2, 1fr);
    }
  }
  
  /* Desktop: 3 columns */
  @media (min-width: 1024px) {
    .cards {
      grid-template-columns: repeat(3, 1fr);
      max-width: 1200px;
      margin: 0 auto;
    }
  }
  
  .card {
    background: white;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
    transition: transform 200ms ease, box-shadow 200ms ease;
  }
  
  .card:hover {
    transform: translateY(-4px);
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
  }
  
  .card-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
  }
  
  .card-body {
    padding: 1.5rem;
  }
</style>
```

## Bento Grid (2026 Trend)

```html
<!-- Asymmetric, modular layout -->
<section class="bento-grid">
  <div class="bento-item bento-lg">
    <h2>Featured</h2>
  </div>
  <div class="bento-item">Item 2</div>
  <div class="bento-item">Item 3</div>
  <div class="bento-item bento-lg">Item 4</div>
</section>

<style>
  .bento-grid {
    display: grid;
    gap: 1.5rem;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  }
  
  .bento-lg {
    grid-column: span 2;
    grid-row: span 2;
  }
  
  /* Tablet: 2-column base */
  @media (min-width: 768px) {
    .bento-grid {
      grid-template-columns: repeat(4, 1fr);
      grid-template-rows: repeat(3, auto);
    }
    
    .bento-lg {
      grid-column: span 2;
      grid-row: span 2;
    }
  }
</style>
```

## Sidebar + Main Content Layout

```html
<div class="layout-sidebar">
  <aside class="sidebar">
    <nav>Navigation</nav>
  </aside>
  <main class="content">
    <article>Main content</article>
  </main>
</div>

<style>
  .layout-sidebar {
    display: grid;
    gap: 2rem;
  }
  
  /* Mobile: stacked */
  @media (max-width: 1024px) {
    .layout-sidebar {
      grid-template-columns: 1fr;
    }
    
    .sidebar {
      order: 2;  /* Content first on mobile */
    }
  }
  
  /* Desktop: sidebar on left */
  @media (min-width: 1024px) {
    .layout-sidebar {
      grid-template-columns: 280px 1fr;
    }
    
    .sidebar {
      position: sticky;
      top: 100px;
      max-height: calc(100vh - 120px);
      overflow-y: auto;
    }
  }
</style>
```

## Container Query Pattern (Modern)

```html
<section class="card-container">
  <div class="card">
    <!-- Content adapts based on container width, not viewport -->
  </div>
</section>

<style>
  .card-container {
    container-type: inline-size;
  }
  
  .card {
    padding: 1rem;
  }
  
  /* Adapt when container < 300px wide */
  @container (max-width: 300px) {
    .card {
      padding: 0.5rem;
    }
    
    .card h2 {
      font-size: 1rem;
    }
  }
  
  /* Adapt when container > 500px wide */
  @container (min-width: 500px) {
    .card {
      display: grid;
      grid-template-columns: 150px 1fr;
      gap: 1rem;
    }
  }
</style>
```
