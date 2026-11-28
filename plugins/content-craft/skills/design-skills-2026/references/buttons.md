# Buttons and Interactive Elements

Purpose: Button anatomy, primary/secondary/tertiary/danger/success CSS, sizes, groups, icon buttons, button a11y.

## Contents

- [Button Anatomy](#button-anatomy)
- [Button Style Categories](#button-style-categories)
- [Button Size Variants](#button-size-variants)
- [Button Group & Icon Buttons](#button-group--icon-buttons)
- [Button Accessibility](#button-accessibility)

## Button Anatomy

**Essential Properties:**
- **Padding**: 8–12px vertical, 16–24px horizontal (touch-friendly)
- **Min height**: 44–48px (comfortable tap target)
- **Border radius**: 6–8px (modern, friendly feel)
- **Font weight**: 600 (semibold, stands out from body text)
- **Cursor**: `pointer` (indicates clickability)
- **Transition**: 150–250ms (smooth state changes)

## Button Style Categories

### 1. Primary Button (Main Action)

**Purpose:** Most important action on page (submit, "Get Started", "Buy Now")

```css
.btn-primary {
  background: #0284C7;      /* Brand blue */
  color: #FFFFFF;
  border: none;
  padding: 10px 24px;
  border-radius: 8px;
  font-weight: 600;
  font-size: 1rem;
  cursor: pointer;
  transition: all 200ms ease;
}

.btn-primary:hover {
  background: #0369A1;      /* Darker blue */
  transform: translateY(-2px);  /* Lift effect */
  box-shadow: 0 4px 12px rgba(2, 132, 199, 0.3);
}

.btn-primary:active {
  background: #0D47A1;      /* Darkest */
  transform: translateY(0);  /* Back to baseline */
}

.btn-primary:focus-visible {
  outline: 3px solid #0284C7;
  outline-offset: 2px;
}

.btn-primary:disabled {
  opacity: 0.5;
  cursor: not-allowed;
  transform: none;
}
```

**Complementary Accent Example (Blue + Orange):**
```css
.btn-primary {
  background: #0284C7;      /* Blue */
  color: #FFFFFF;
  /* ... */
}

/* On dark backgrounds */
body.dark {
  --primary: #38BDF8;       /* Lighter blue for contrast */
  --accent: #EA580C;        /* Orange accent */
}
```

### 2. Secondary Button (Alternative Action)

**Purpose:** Less prominent action ("Cancel", "Skip", "Learn More")

```css
.btn-secondary {
  background: #F1F5F9;      /* Light gray */
  color: #0F172A;           /* Near-black text */
  border: 1px solid #E2E8F0;
  padding: 10px 24px;
  border-radius: 8px;
  font-weight: 600;
  cursor: pointer;
  transition: all 200ms ease;
}

.btn-secondary:hover {
  background: #E2E8F0;      /* Slightly darker */
  border-color: #CBD5E1;
}

.btn-secondary:active {
  background: #CBD5E1;
}

/* Dark mode */
@media (prefers-color-scheme: dark) {
  .btn-secondary {
    background: #1E293B;
    color: #F1F5F9;
    border-color: #334155;
  }
  
  .btn-secondary:hover {
    background: #334155;
  }
}
```

### 3. Tertiary Button (Ghost/Outline)

**Purpose:** Minimal importance ("View Details", "Undo", documentation links)

```css
.btn-tertiary {
  background: transparent;
  color: #0284C7;           /* Brand blue */
  border: 2px solid #0284C7;
  padding: 8px 22px;        /* Adjust for border */
  border-radius: 8px;
  font-weight: 600;
  cursor: pointer;
  transition: all 200ms ease;
}

.btn-tertiary:hover {
  background: #F0F9FF;      /* Light blue tint */
  border-color: #0369A1;
  color: #0369A1;
}

.btn-tertiary:active {
  background: #E0F2FE;
}
```

### 4. Danger Button (Destructive Action)

**Purpose:** Delete, remove, clear ("Delete Account", "Clear History")

```css
.btn-danger {
  background: #DC2626;      /* Red */
  color: #FFFFFF;
  border: none;
  padding: 10px 24px;
  border-radius: 8px;
  font-weight: 600;
  cursor: pointer;
  transition: all 200ms ease;
}

.btn-danger:hover {
  background: #B91C1C;      /* Darker red */
  box-shadow: 0 4px 12px rgba(220, 38, 38, 0.3);
}

.btn-danger:active {
  background: #991B1B;
}

/* Require confirmation pattern: JS sets data-confirm="pending" on first click
   and swaps the label; `content` only works on ::before/::after, not on the button */
.btn-danger[data-confirm="pending"] {
  background: #EA580C;      /* Orange warning */
}
.btn-danger[data-confirm="pending"]::after {
  content: " - are you sure?";
}
```

### 5. Success State Button

**Purpose:** Confirmation feedback

```css
.btn-primary.is-loading {
  background: #16A34A;      /* Green */
  pointer-events: none;
}

.btn-primary.is-success {
  background: #16A34A;
  animation: pulse 2s ease-out;
}

@keyframes pulse {
  0% {
    box-shadow: 0 0 0 0 rgba(22, 163, 74, 0.7);
  }
  100% {
    box-shadow: 0 0 0 10px rgba(22, 163, 74, 0);
  }
}
```

## Button Size Variants

```css
/* Small button: compact spaces, secondary actions */
.btn-sm {
  padding: 6px 12px;
  font-size: 0.875rem;
  min-height: 36px;
}

/* Default button (44–48px) */
.btn {
  padding: 10px 24px;
  font-size: 1rem;
  min-height: 44px;
}

/* Large button: primary CTAs, hero sections */
.btn-lg {
  padding: 12px 32px;
  font-size: 1.125rem;
  min-height: 56px;
}

/* Full width: mobile forms, mobile-first design */
.btn-full {
  width: 100%;
  
  @media (min-width: 640px) {
    width: auto;
  }
}
```

## Button Group & Icon Buttons

```html
<!-- Button group (e.g., tab navigation) -->
<div class="button-group" role="tablist">
  <button class="btn btn-group-item active" 
          role="tab" aria-selected="true">Option 1</button>
  <button class="btn btn-group-item" 
          role="tab" aria-selected="false">Option 2</button>
</div>

<!-- Icon button (e.g., close, menu) -->
<button class="btn-icon" aria-label="Close dialog">
  <svg width="24" height="24" viewBox="0 0 24 24" 
       fill="none" stroke="currentColor" stroke-width="2">
    <line x1="18" y1="6" x2="6" y2="18"></line>
    <line x1="6" y1="6" x2="18" y2="18"></line>
  </svg>
</button>

<style>
  .btn-icon {
    background: transparent;
    border: none;
    width: 44px;
    height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    border-radius: 8px;
    transition: background 200ms ease;
  }
  
  .btn-icon:hover {
    background: #F1F5F9;
  }
</style>
```

## Button Accessibility

**Keyboard Navigation:**
- All buttons must be keyboard accessible (Tab, Enter, Space)
- Focus state always visible (blue outline, no `outline: none`)
- State clearly communicated to screen readers

```css
/* MUST NOT hide focus! */
button:focus-visible {
  outline: 3px solid #0284C7;
  outline-offset: 2px;
}

/* If button has loading state, communicate to screen readers */
<button aria-busy="true" disabled>
  <span aria-hidden="true">⏳</span>
  Loading...
</button>
```

**Active State for Toggle Buttons:**
```html
<button aria-pressed="false" data-toggle="favorite">
  ♡ Add to Favorites
</button>

<style>
  button[aria-pressed="true"] {
    background: #EC4899;
    color: white;
  }
  
  button[aria-pressed="true"]::before {
    content: "♥";
  }
</style>
```
