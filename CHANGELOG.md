# Changelog

Changelog for the `rajnandan1` plugin. This repo previously shipped five separate plugins (image-manipulation, svelte-coding, svg-animations, no-slop, kenthompson); their histories live in git.

## 1.0.0

- Initial release of `rajnandan1`: one plugin carrying all seven skills — kenthompson, remove-slop, image-resize, png-to-svg, format-convert, shadcn-svelte, animate-svg.
- One `hooks/hooks.json`: both always-on SessionStart modes (kenthompson, no-slop) and both PostToolUse image validators.
- Per-skill `agents/openai.yaml` sidecars so the set works on Codex and other Agent-Skills harnesses via `npx skills add`.
- Breaking: replaces the five per-plugin installs with no migration path. Install fresh with `claude plugin install rajnandan1@such-skills`.
