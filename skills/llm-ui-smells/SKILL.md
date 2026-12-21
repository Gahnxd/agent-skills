---
name: llm-ui-smells
description: prevent and correct generic ai-generated ui patterns when building frontend screens, creating new web app interfaces, modifying react or other frontend components, redesigning dashboards, or reviewing ui/ux for unnecessary decoration, awkward copy, and misleading states. apply during ordinary frontend implementation, not only when explicitly asked for a ui-smells review.
---

# LLM UI Smells

Create purposeful, usable interfaces without generic AI decoration. Apply the motivated-move test: each visual element must help users understand their context, recognize state, or take an action. Treat smells as diagnostic heuristics, never automatic bans.

## Precedence

Follow explicit user requirements, accessibility and functional correctness, then existing product design systems and established component conventions. Apply this skill where those leave discretion. If a requested pattern resembles a smell, retain it when it serves a real purpose. Never silently change business logic or remove meaningful information.

## Workflow

1. **Classify task.** For review-only work, inspect and report without editing. For implementation, use the following steps throughout the work, including ordinary frontend requests.
2. **Inspect context before coding.** Identify primary user, task, decision, action, critical data, and states. In existing apps, inspect representative screens, components, tokens, and copy. For new apps without a design system, establish a restrained direction using `references/design-guidelines.md` rather than defaulting to an AI template.
3. **Pre-implementation audit.** Before writing UI, identify likely smells in proposed layout, text, cards, badges, gradients, and motion. Choose an information hierarchy and decide what each decorative element actually communicates. Consult `references/smells.md` and `references/examples.md` when relevant. Do this internally unless the user requests a design plan.
4. **Implement deliberately.** Reuse project patterns. Use functional copy, accurate status indicators, clear primary actions, and appropriate information density. Apply the motivated-move test to new components as they are written, not only at the end.
5. **Inspect and iterate.** Render the page where tooling permits; inspect desktop and narrow widths and at least loading, empty, error, and success states that exist. Check keyboard focus, contrast, reduced motion, and whether labels reflect user tasks. Run applicable build/tests. Fix meaningful issues; never claim visual checks if rendering was unavailable.
6. **Final audit.** Apply `references/review-checklist.md`; compare the outcome to the original task and preserve established brand and behavior. If review-only, report prioritized findings with location, user impact, and specific fix. If implementing, summarize changed UI decisions and what was actually verified; mention unresolved checks concisely.

## Core guardrails

- Avoid decorative uppercase monospace eyebrows, default purple auroras, excessive card nesting, gratuitous glow/blur, emoji furniture, fake telemetry, and performative marketing copy.
- Avoid the second-order trap: cream/serif/terracotta is not a universal alternative. Choose aesthetics for the actual product, not for anti-AI signaling.
- Do not show `LIVE`, `VERIFIED`, `SYNCED`, or pulse indicators without real supporting state. Preserve legitimate security, privacy, and operational notices when users need them.
- Prefer hierarchy, spacing, typography, and alignment to additional containers; preserve affordances and accessibility.
- Do not replace real user-visible state with prettier but less informative copy. Do not invent metrics or data.

## Reference routing

- `references/smells.md`: taxonomy, diagnostic signals, and exceptions.
- `references/design-guidelines.md`: selecting and implementing a coherent direction, particularly in new apps.
- `references/examples.md`: concrete before/after transformations.
- `references/review-checklist.md`: pre-build and final verification and review format.

Source inspiration: [LLM UI Smells & How to Avoid Them](https://gist.github.com/birep/bb865b2799d3f86d55fde62d7911afbb) by birep. These instructions are an adapted operational checklist, not a reproduction of the guide.
