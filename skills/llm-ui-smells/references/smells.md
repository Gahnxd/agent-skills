# Eight UI smells: diagnostic guide

For every flagged pattern, identify the concrete user cost and preserve exceptions with functional purpose.

1. **Monospace eyebrows and tactical furniture:** Repeated `// 01 MODULE` labels or fake serial numbering above obvious headings add noise. Remove unless the identifiers are genuine and useful.
2. **Context leakage:** Build-tool names, developer constraints, schema terms, or prompt language surface in user copy. Replace with user tasks and outcomes; keep implementation disclosures when relevant to privacy, trust, or decisions.
3. **Pulsing badges and fake telemetry:** Permanent `LIVE`, `VERIFIED`, `SYSTEM READY` labels or pulsing dots suggest changing state where none exists. Display real exceptional states, errors, and active progress; never invent health indicators.
4. **Purple/aurora monoculture:** Unmotivated violet gradients, glowing blobs, and generic SaaS styling obscure product identity. Choose palette from context and existing brand; gradients are acceptable when meaningful.
5. **Fingernail cards and card inception:** Decorative card tabs and nested rounded panels create excessive chrome. Group by spacing, dividers, typography, and relative priority; retain cards where grouping or interaction requires boundaries.
6. **Emoji/icon over-decoration:** Emoji preceding every heading, button, or menu item compete with labels. Use a consistent icon system only where icons improve recognition; preserve intentional brand or audience-appropriate emoji.
7. **Performative marketing copy:** `Unleash`, `supercharge`, repeated taglines, and explanatory text that merely restates buttons. Replace with literal action labels, precise headings, and helpful instructions only where needed.
8. **Tasteful-AI trap:** Defaulting to cream backgrounds, editorial serifs, terracotta/sage accents, and slashes to escape purple templates. Design for the domain, user, and brand instead.

## Diagnostic questions

- What user task, state, or hierarchy does the element communicate?
- Would removing it make the interface harder to use?
- Does the wording make sense without the original developer prompt?
- Is a badge based on actual application data?
- Are many equally sized cards hiding priority and relationships?
- Does the alternative preserve real behavior and accessibility?

Adapted from https://gist.github.com/birep/bb865b2799d3f86d55fde62d7911afbb
