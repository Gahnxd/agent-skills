# Before / after decisions

These are patterns to adapt, not mandatory replacements.

## Dashboard header

Before: `// 01 CONTROL CENTER` above `Project Dashboard`, a pulsing `SYSTEM READY` pill, and `Supercharge your productivity` subtitle.

After: `Projects` heading, `New project` action, and a visible sync warning only when synchronization actually fails. The heading establishes context; the button offers the next step; the warning communicates real state.

## Analytics layout

Before: 12 equally prominent rounded cards, each nested inside a bordered container, with a large glowing gradient behind the chart.

After: Place the primary chart and its filters in the main workspace, compact related KPIs into a summary row, and use dividers to separate secondary details. Retain individual cards only for independently actionable groups.

## Import workflow

Before: `UNLEASH SEAMLESS IMPORTS` heading, a `LIVE` badge, and `Add a reference to something whose value you know` beside `Add a reference`.

After: `Import records` heading, `Add known value` button, concise validation errors beside invalid fields, and `Importing 12 of 30` only during an actual import.

## New app with no design system

Before: Pick violet gradients, three equal feature cards, large rounded surfaces, and marketing copy by default.

After: Identify that the app is an internal inventory tool; prioritize searchable records, filters, a clear add action, dense readable rows, and restrained accent color. Establish reusable spacing and typography tokens before building screens.

## Review-only output example

- **High | Header / status pill | Fake telemetry:** `LIVE` is always shown, implying monitoring that does not exist. Remove the pill or connect it to actual status and timestamp.
- **Medium | Summary section | Card inception:** Nested borders obscure the main chart. Flatten the inner containers and retain one clear group boundary.
- **Keep | Error banner:** It reports a real failed sync and provides a retry action.
