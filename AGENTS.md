# gahnxd-skills

Personal agent skills repository. Works with Claude Code, Codex and Antigravity.

- Each skill lives in `skills/<name>/SKILL.md` (YAML frontmatter with `name` and `description`, then Markdown instructions).
- The frontmatter `name` must equal the folder name. Keep supporting files in `references/`, `scripts/` or `examples/` inside the skill folder.
- Use only the `name` and `description` frontmatter keys for portability. Other keys (`license`, `metadata`, `disable-model-invocation`) are Claude Code extras and other tools ignore them.
- Run `scripts/validate.sh` after any change.
- Add each new skill to the table in `README.md`.
