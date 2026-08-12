# Changelog

## 1.0.0

- Initial release with the `kenthompson` skill: six tripwires (re-partition over patching, collapse translating layers, bottom-up growth, shrinking interfaces, brute force before cleverness, plain bytes at the seams), each carrying its verified citation, plus a blast-radius rule that makes small rewrites and proposes big ones.
- Always-on `SessionStart` hook that injects the full ruleset into every session with zero setup. Opt out per session with "stop kenthompson" or "normal mode", or permanently via `~/.claude/.kenthompson-off`.
- Statusline script (`hooks/kenthompson-statusline.sh`) that prints a phosphor-green `[KEN]` badge while always-on mode is active, for composing into a user's `statusLine` command.
