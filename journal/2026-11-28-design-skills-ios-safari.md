# 2026-11-28 — `content-craft`: design-skills-2026 als Index + iOS/Safari-Referenz (0.2.0)

## Anlass

`SKILL.md` lag mit 1.706 Zeilen als ein Block vor und wurde bei jedem Laden komplett in den
Kontext gezogen. Für iPhone, iPad, Safari und In-App-Browser (LinkedIn, Instagram, Facebook)
fehlte belegtes Wissen; wer den Skill lud, musste neu recherchieren.

## Was geändert wurde

- `SKILL.md` ist jetzt Einstieg und Index (153 Zeilen): Trigger in der `description`,
  acht iOS-Regeln, allgemeine harte Regeln, Referenzkarte, Onboarding-Zeiger, Ship-Checkliste.
- Detailwissen thematisch nach `references/` verschoben, Inhalt unverändert bis auf vier
  Korrekturen: `accessibility.md`, `buttons.md`, `color.md`, `components.md`, `layout.md`,
  `mobile.md`, `motion.md`, `performance.md`, `typography.md`. Dateien über 100 Zeilen haben
  ein Inhaltsverzeichnis.
- Neu: `references/apple-ios-safari.md`, jede Regel mit Wert, Fallstrick, Quelle und
  Prüfdatum; Browserstände aus MDN browser-compat-data 8.1.11.

## Entscheidungen

- **Englisch**, wie der Rest des Skills: eine Sprache je Skill.
- **Basis WCAG 2.2 AA** statt 2.1: 2.2 ist die geltende W3C-Empfehlung und bringt SC 2.5.8
  (24x24 CSS px), auf den sich die Touch-Regeln stützen.
- **Belegstufe je Regel**: primär (Apple, WebKit, W3C, MDN/BCD) oder community. Die
  16-px-Auto-Zoom-Schwelle ist von Apple nicht dokumentiert und steht deshalb als community.
- **`interactive-widget` nur als Ausblick**: in Safari 27.3 erst Beta, deshalb bleibt
  VisualViewport-Code die Regel.

## Korrigiert beim Umzug

- Thumb-Zone-Diagramm behauptete „oben leicht erreichbar"; ersetzt durch Hoobers
  Genauigkeitswerte (Mitte 7 mm, Ränder 9 mm, Ecken 12 mm).
- Danger-Button setzte `content` auf das Element selbst (wirkungslos); jetzt `::after`.
- Typografie: positives Letter-Spacing für Überschriften widersprach dem Codebeispiel (-0.02em).
- Touch-Ziele: 48 px vs. 44 px stand widersprüchlich in drei Dateien; jetzt einheitlich
  44 px (HIG), 48 px (Material), 24 px (WCAG-Untergrenze).

## Gestrichen

Allgemeinplätze ohne Handlungswert („Human-Centered Design", „Design System Thinking"),
„Gesture navigation as primary interaction" (widerspricht WCAG 2.5.1, Gesten brauchen eine
Alternative), Statuszeile „Last Reviewed", das alte Inhaltsverzeichnis.

## Nicht gemacht

Keine Evals für den Skill, `content-craft` hat weder `specs/` noch `tests/content-craft/`.
Der Struktur-Test (`tests/structure/check.sh`) ist grün.
