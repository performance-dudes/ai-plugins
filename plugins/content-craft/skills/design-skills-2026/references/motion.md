# Motion and Micro-Interactions

Purpose: When to animate, micro-interaction CSS, prefers-reduced-motion patterns.

## Contents

- [When to Use Motion (2026 Best Practice)](#when-to-use-motion-2026-best-practice)
- [Micro-Interaction Examples](#micro-interaction-examples)
- [Respecting User Preferences](#respecting-user-preferences)

## When to Use Motion (2026 Best Practice)

**Use motion for:**
- ✓ Providing feedback (button press, form error, success)
- ✓ Guiding attention (entrance animations, focus states)
- ✓ Communicating status (loading spinners, progress bars)
- ✓ Delighting users (subtle hover effects, micro-animations)

**Avoid motion for:**
- ✗ Distraction (auto-playing videos, blinking ads)
- ✗ Accessibility issues (flashing > 3 times/sec causes seizures)
- ✗ Performance issues (janky animations frustrate users)
- ✗ Users with `prefers-reduced-motion` setting

## Micro-Interaction Examples

```css
/* Button feedback on click */
.btn {
  transition: all 200ms ease;
  position: relative;
}

.btn:active {
  transform: scale(0.98);
  box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.1);
}

/* Smooth hover effect */
.card {
  transition: transform 300ms ease, box-shadow 300ms ease;
}

.card:hover {
  transform: translateY(-8px);
  box-shadow: 0 12px 24px rgba(0, 0, 0, 0.15);
}

/* Loading state animation */
@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}

.spinner {
  animation: spin 1s linear infinite;
}

/* Fade in on page load */
@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.fade-in {
  animation: fadeIn 500ms ease-out;
}

/* Pulse effect for CTAs */
@keyframes pulse {
  0%, 100% {
    opacity: 1;
  }
  50% {
    opacity: 0.7;
  }
}

.cta:not(:disabled) {
  animation: pulse 3s ease-in-out infinite;
}
```

## Respecting User Preferences

```css
/* Disable animations for users who prefer reduced motion */
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}

/* Or create minimal animation alternative */
@media (prefers-reduced-motion: reduce) {
  .card:hover {
    /* No transform, just opacity/color change */
    background-color: #F0F9FF;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  }
}

@media (prefers-reduced-motion: no-preference) {
  .card:hover {
    /* Full animation for users comfortable with motion */
    transform: translateY(-8px);
    box-shadow: 0 12px 24px rgba(0, 0, 0, 0.15);
  }
}
```
