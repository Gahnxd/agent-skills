# Purposeful design direction

## Existing products

Inspect a few representative screens, the component library, theme tokens, typography, and navigation patterns. Reuse them unless the user requests a redesign. Do not introduce a competing visual language to fix isolated smells.

## New products

1. Write a one-sentence definition of the user and primary job. Decide whether the interface is a dense operational workspace, analysis dashboard, form workflow, or editorial/informational surface.
2. Establish a small, coherent token set: type scale, spacing rhythm, surfaces, borders, text contrast, and one or two meaningful accents. Choose colors from domain or brand rather than stock AI gradients or their fashionable opposites.
3. Give the primary action and workspace clear priority. Use asymmetry when information priority warrants it, not as a decorative rule. Keep secondary context compact and navigable.
4. Use headings for structure, labels for actions, and helper copy only where the user might otherwise make a mistake. Avoid internal technical vocabulary unless users are technical and it is actionable.
5. Use cards for real groups, repeated comparable records, or interactive units. Prefer whitespace and dividers for simple section separation.
6. Reserve badges and motion for meaningful state, change, or progress. Use real data and respect reduced-motion settings.
7. Test information density at narrow widths: stack by priority, retain labels, prevent clipped actions and horizontal overflow, and keep tabular comparisons usable.
8. Check keyboard navigation, focus visibility, readable contrast, and non-color-only indicators.

## Conflict examples

- If a brand specifies purple, keep purple; remove only unmotivated glows and gradients.
- If an operations dashboard genuinely monitors connectivity, keep live status and show timestamps/errors.
- If a card contains independent controls and status, a card may be the clearest grouping.
- If an explicit user requirement asks for animation, implement it with a functional purpose and reduced-motion fallback.
