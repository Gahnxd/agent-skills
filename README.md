# gahnxd-skills

My personal collection of agent skills (`SKILL.md` format). Works with Claude Code, Codex and Antigravity.

## Skills

| Skill | What it does |
| --- | --- |
| [asd-ste100](skills/asd-ste100) | Rewrite text in ASD-STE100 Simplified Technical English so it can't be misread. |
| [i-have-adhd](skills/i-have-adhd) | Shapes output for an ADHD reader: next action first, numbered steps, no tangents. Manual (`/i-have-adhd`). |
| [llm-ui-smells](skills/llm-ui-smells) | Prevents and corrects generic AI-generated UI patterns. |
| [thermo-nuclear-code-quality-review](skills/thermo-nuclear-code-quality-review) | Extremely strict maintainability review. Manual only. |
| [ui-ux-principles](skills/ui-ux-principles) | 58 concrete UI, UX and motion principles for building and reviewing interfaces. |

## Install

### Claude Code plugin

```
/plugin marketplace add Gahnxd/gahnxd-skills
/plugin install gahnxd-skills@gahnxd-skills
```

### Any agent (symlinks)

```sh
git clone git@github.com:Gahnxd/gahnxd-skills.git && cd gahnxd-skills

scripts/install.sh claude        # ~/.claude/skills
scripts/install.sh codex         # ~/.codex/skills
scripts/install.sh antigravity   # ~/.gemini/antigravity/skills

# only some skills, or into one project instead of globally
scripts/install.sh codex --project ~/code/app asd-ste100 ui-ux-principles
```

Project-level locations: `.claude/skills/` (Claude Code), `.agents/skills/` (Codex), `.agent/skills/` (Antigravity).

Manual-only skills (`disable-model-invocation`) are a Claude Code feature; Codex and Antigravity may trigger them automatically.

## Adding a skill

1. Create `skills/<name>/SKILL.md` with frontmatter:
   ```markdown
   ---
   name: <name>          # must match the folder name
   description: When to use it, with trigger phrases.
   ---
   ```
2. Put supporting material in `references/`, `scripts/` or `examples/` inside the skill folder.
3. Run `scripts/validate.sh`.
4. Add a row to the table above.

Packaged `.skill` / `.zip` files are build artifacts and are git-ignored.
