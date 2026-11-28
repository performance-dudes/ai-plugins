# Mobile-First: Touch, Navigation, Forms

Purpose: Touch target sizing, thumb zone, bottom nav, hamburger menu, mobile form markup.

## Contents

- [Design Priority on Mobile](#design-priority-on-mobile)
- [Touch-Friendly UI Elements](#touch-friendly-ui-elements)
- [Mobile Navigation Patterns](#mobile-navigation-patterns)
- [Form Design for Mobile](#form-design-for-mobile)

## Design Priority on Mobile

**Constraints Drive Better Design:**
- Limited screen real estate → Cut to essential content
- Touch UI → Larger tap targets (44×44px minimum, Apple HIG; 48×48px preferred, Material; 24×24px legal floor, WCAG 2.5.8)
- Mobile performance → Lightweight assets, critical CSS
- Network considerations → Lazy loading, efficient images

## Touch-Friendly UI Elements

**Spacing & Sizing:**
```css
/* Minimum 44×44px tap targets (Apple), 48×48px preferred (Google) */
button, a, input[type="checkbox"], input[type="radio"] {
  min-width: 44px;
  min-height: 44px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

/* Spacing between touch targets: 8px minimum */
button + button {
  margin-left: 0.5rem;
}

/* Adjust for mobile */
@media (max-width: 640px) {
  button {
    min-height: 48px;
    padding: 12px 24px;
    width: 100%;  /* Full width on mobile */
  }
}
```

**Touch accuracy by screen region (Hoober, Designing for Touch):**
```
    ┌─────────────────┐
    │12mm   9mm   12mm│  corners: least accurate
    │                 │
    │9mm    7mm    9mm│  center: viewed and touched most,
    │                 │          fastest, most accurate
    │12mm   9mm   12mm│
    └─────────────────┘
    values = minimum target size per region
```

- Put primary content and actions toward the center; give edge and corner targets more size.
- The popular green/yellow/red "thumb zone" chart is wrong by its own author's account: grips
  shift constantly, and a little under half of all touches are one-handed.
- Avoid critical interactions at extreme corners.

Source: https://www.4ourthmobile.com/publications/designing-for-touch (checked 2026-11-28)

## Mobile Navigation Patterns

**Pattern 1: Bottom Navigation (e-commerce, social)**
```html
<nav class="bottom-nav" aria-label="Main navigation">
  <a href="/" class="bottom-nav-item active" aria-current="page">
    <svg>...</svg>
    <span>Home</span>
  </a>
  <a href="/search" class="bottom-nav-item">
    <svg>...</svg>
    <span>Search</span>
  </a>
</nav>

<style>
  .bottom-nav {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(60px, 1fr));
    border-top: 1px solid #E2E8F0;
    background: white;
    z-index: 1000;
  }
  
  .bottom-nav-item {
    padding: 0.75rem;
    text-align: center;
    color: #64748B;
    text-decoration: none;
    transition: color 200ms ease;
  }
  
  .bottom-nav-item.active,
  .bottom-nav-item:hover {
    color: #0284C7;
  }
  
  /* Hide on desktop */
  @media (min-width: 768px) {
    .bottom-nav {
      display: none;
    }
  }
</style>
```

**Pattern 2: Hamburger Menu (responsive, desktop-friendly)**
```html
<header>
  <button class="menu-toggle" aria-label="Toggle menu" aria-expanded="false">
    <span></span>
    <span></span>
    <span></span>
  </button>
  <nav class="menu" id="main-menu">
    <a href="/">Home</a>
    <a href="/about">About</a>
  </nav>
</header>

<style>
  .menu-toggle {
    display: flex;
    flex-direction: column;
    gap: 4px;
    background: none;
    border: none;
    cursor: pointer;
  }
  
  .menu-toggle span {
    width: 24px;
    height: 3px;
    background: #0F172A;
    transition: all 200ms ease;
  }
  
  /* Hide menu by default on mobile */
  .menu {
    display: none;
    position: absolute;
    top: 60px;
    left: 0;
    right: 0;
    background: white;
    border-bottom: 1px solid #E2E8F0;
    flex-direction: column;
  }
  
  .menu.open {
    display: flex;
  }
  
  /* Show menu on desktop */
  @media (min-width: 768px) {
    .menu-toggle {
      display: none;
    }
    
    .menu {
      display: flex;
      flex-direction: row;
      position: static;
      background: none;
      border: none;
      gap: 2rem;
    }
  }
</style>
```

## Form Design for Mobile

```html
<!-- Mobile-optimized form -->
<form>
  <div class="form-group">
    <label for="name">Full Name *</label>
    <input 
      id="name" 
      type="text" 
      required 
      autocomplete="name"
      aria-describedby="name-hint"
      inputmode="text"
    />
    <span id="name-hint" class="hint">First and last name</span>
  </div>
  
  <div class="form-group">
    <label for="email">Email *</label>
    <input 
      id="email" 
      type="email" 
      required 
      autocomplete="email"
      inputmode="email"
    />
  </div>
  
  <button type="submit" class="btn btn-primary btn-lg btn-full">
    Submit
  </button>
</form>

<style>
  .form-group {
    margin-bottom: 1.5rem;
    display: flex;
    flex-direction: column;
  }
  
  label {
    font-weight: 600;
    margin-bottom: 0.5rem;
    font-size: 0.875rem;
  }
  
  input, textarea, select {
    padding: 12px;
    border: 1px solid #E2E8F0;
    border-radius: 8px;
    font-size: 16px;  /* Prevents auto-zoom on iOS */
    font-family: inherit;
    transition: border-color 200ms ease;
  }
  
  input:focus,
  textarea:focus,
  select:focus {
    outline: none;
    border-color: #0284C7;
    box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.1);
  }
  
  .hint {
    font-size: 0.75rem;
    color: #64748B;
    margin-top: 0.25rem;
  }
  
  /* Full width button on mobile */
  .btn-full {
    width: 100%;
    margin-top: 1rem;
  }
  
  @media (min-width: 640px) {
    .btn-full {
      width: auto;
    }
  }
</style>
```
