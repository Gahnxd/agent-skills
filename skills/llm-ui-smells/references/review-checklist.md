# UI review checklist

## Before implementation

- Identify user, core task, primary action, essential data, and meaningful states.
- Check for existing design conventions; if none, define a context-specific direction.
- Assess proposed text, layout, icons, cards, colors, badges, and motion for unmotivated decoration.
- Preserve user requirements, accessibility, functional behavior, and truthful disclosures.

## During implementation

- Keep the primary workspace and next action apparent.
- Use direct task-oriented copy; remove redundant helper text and prompt leakage.
- Avoid nested containers without semantic or interactive value.
- Back status indicators with real data; avoid decorative motion.

## Before completion

- Inspect the rendered screen if possible, including desktop and narrow layout.
- Check empty, loading, error, and success states where applicable.
- Check keyboard/focus, contrast, and reduced motion.
- Run relevant tests/build; disclose unverified visual checks.
- Compare changes against the user request and existing product patterns.

## Review-only response

Report findings in descending severity: **severity | location | smell | user impact | specific fix**. Include a short `Keep` section for intentional patterns. Do not invent findings when screenshots/code are missing, and do not modify files in a review-only task.

## Implementation response

Briefly state changed components, main usability/design decisions, checks actually performed, and any remaining verification gap. Do not claim the UI was visually inspected unless it was rendered and inspected.
