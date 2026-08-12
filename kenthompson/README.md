# Ken Thompson Plugin for Claude Code

> Unix-school code shape, always on: throw away and re-partition, collapse translating layers, build bottom-up, shrink interfaces, brute force first, plain bytes at the seams.

## Installation

### Quick install (npx)

```bash
npx skills add rajnandan1/such-skills/kenthompson
```

### Claude Code (CLI)

```bash
claude plugin marketplace add rajnandan1/such-skills
claude plugin install kenthompson@such-skills
```

## Skills

### kenthompson

One skill, six tripwires. A tripwire names a moment that occurs mid-coding and the reflex it fires:

| Tripwire | Moment | Reflex |
|----------|--------|--------|
| The patch fights the partitioning | Adding the feature means contorting existing code | Throw the unit away and re-partition so the addition becomes easy |
| A layer only translates | A wrapper or adapter exists only to convert shapes | Collapse it; caller meets callee directly |
| Design starts top-down | The task opens with architecture for parts that don't exist | Build the smallest working primitive and grow upward |
| The interface grows | A module exports more than a handful of names | Shrink it; open, close, read, write is the bar |
| Cleverness tempts | An elegant algorithm beckons | Write the brute-force version first; replace when measurement demands |
| A seam appears | Data crosses a boundary between processes or tools | Pass plain bytes; the reader imposes structure |

A blast-radius rule sizes each fix: a rewrite that fits the current change is made, a bigger one is proposed in one line. The user owns thrown-away code.

## Always-on mode

The plugin ships a `SessionStart` hook that injects the full ruleset into every session, with zero setup. You install the plugin and every piece of code Claude writes takes its shape from the tripwires. You'll see `Loading kenthompson mode...` in the status line at session start.

Turning it off:

- Session: say `stop kenthompson` (or `normal mode`, which stops every such-skills mode at once).
- Permanent: `touch ~/.claude/.kenthompson-off` (respects `$CLAUDE_CONFIG_DIR`). Delete the file to turn it back on.

The skill still works when always-on is off; invoke it by hand with `/kenthompson:kenthompson`.

## Statusline badge

The plugin ships `hooks/kenthompson-statusline.sh`, which prints a phosphor-green `[KEN]` badge while always-on mode is active and nothing when you've opted out. Claude Code has a single user-owned `statusLine` setting, so wire it in yourself (or ask Claude to):

```bash
# ~/.claude/settings.json
{ "statusLine": { "type": "command", "command": "bash ~/.claude/statusline-command.sh" } }
```

```bash
# ~/.claude/statusline-command.sh
#!/bin/bash
cat >/dev/null   # drain the stdin JSON Claude Code pipes in
ken=$(sh "$HOME/.claude/plugins/marketplaces/such-skills/kenthompson/hooks/kenthompson-statusline.sh" 2>/dev/null)
printf '%s' "$ken"
```

If you already have a statusline command, append the badge to its output the same way. The badge follows the `~/.claude/.kenthompson-off` flag, so it always matches what the SessionStart hook will do next session.

## Running it with ponytail

kenthompson composes with [ponytail](https://github.com/DietrichGebert/ponytail), and the two never argue: ponytail governs how much code exists (YAGNI, stdlib first, shortest diff), kenthompson governs the shape of what survives (partitioning, layers, growth direction, interfaces, seams). Run both and ponytail asks "how little?" while kenthompson asks "what shape?". Where ponytail's shortest-diff instinct meets kenthompson's throw-it-away reflex, the blast-radius rule decides: small rewrites happen, big ones get proposed first.

## Sources

Every quote in the skill is verified against primary material: Thompson's chapter in *Coders at Work* (2009), the "Unix and Beyond" interview in *IEEE Computer* (May 1999), and "The UNIX Time-Sharing System" (Ritchie & Thompson, CACM 1974). Two attributions are handled honestly rather than laundered: "When in doubt, use brute force" reaches us through Bentley's 1985 CACM column, not a recorded Thompson statement, and the do-one-thing-well, text-streams doctrine belongs to Doug McIlroy. The popular "throwing away 1000 lines" line has no primary source and does not appear in the skill; the *Coders at Work* quotes say the same thing with a real citation.

This plugin is not affiliated with or endorsed by Ken Thompson. It channels documented philosophy; it never speaks as him.

## License

MIT
