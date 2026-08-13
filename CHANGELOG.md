# Changelog

Changelog for the `rajnandan1` plugin. This repo previously shipped five separate plugins (image-manipulation, svelte-coding, svg-animations, no-slop, kenthompson); their histories live in git.

## 1.1.0

- `remove-slop` rewritten in the kenthompson shape: ten tripwires, each a mid-writing moment with a reflex and a one-line before/after pair, under an Orwell-school editor persona. The Edit/Detect/Draft jobs dissolve into blast radius: Claude's own prose gets zero tolerance, a writer's draft gets the minimum effective edit with the voice winning, an audit names and quotes without rewriting.
- The four reference files (`phrases.md`, `structures.md`, `examples.md`, `eval.md`) are deleted; the tripwires carry the patterns.
- The always-on hook preamble now matches the kenthompson framing. Opt-out file, stop phrase, and statusline badge are unchanged.

## 1.0.0

- Initial release of `rajnandan1`: one plugin carrying all seven skills — kenthompson, remove-slop, image-resize, png-to-svg, format-convert, shadcn-svelte, animate-svg.
- One `hooks/hooks.json`: both always-on SessionStart modes (kenthompson, no-slop) and both PostToolUse image validators.
- Per-skill `agents/openai.yaml` sidecars so the set works on Codex and other Agent-Skills harnesses via `npx skills add`.
- Breaking: replaces the five per-plugin installs with no migration path. Install fresh with `claude plugin install rajnandan1@such-skills`.
