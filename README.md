# Such Skills

> One Claude Code plugin, seven skills: Unix-school code shape, slop-free prose, image tools, SVG animation, and shadcn-svelte. Built and used daily by [Raj Nandan Sharma](https://rajnandan.com).

## Installation

### Claude Code

```bash
claude plugin marketplace add rajnandan1/such-skills
claude plugin install rajnandan1@such-skills
```

Installs the whole set as a managed bundle that updates when the version bumps.

### Codex and other agents

```bash
npx skills add rajnandan1/such-skills
```

Copies the skills you pick into your project as ordinary files you own. Pull later changes with `npx skills update`.

## Update

```bash
claude plugin marketplace update such-skills
claude plugin update rajnandan1@such-skills
```

## Skills

| Skill | Invoke | What it does |
| ----- | ------ | ------------ |
| **kenthompson** | `/rajnandan1:kenthompson` | Unix-school code shape, always on: six tripwires that fire on recognizable mid-coding moments, each citing its primary source |
| **remove-slop** | `/rajnandan1:remove-slop` | Slop-free prose, always on: voice-preserving edits, detect-without-rewriting audits, zero-tolerance drafting, 30+ patterns caught |
| **image-resize** | `/rajnandan1:image-resize` | Resize and crop to exact dimensions for 60+ platform presets, YouTube to Play Store |
| **png-to-svg** | `/rajnandan1:png-to-svg` | Trace bitmaps into smooth SVG with potrace, one color layer at a time |
| **format-convert** | `/rajnandan1:format-convert` | Lossless conversion between PNG, JPG, WebP, TIFF, BMP, GIF, HEIC, and AVIF |
| **shadcn-svelte** | `/rajnandan1:shadcn-svelte` | shadcn-svelte component detection and documentation for SvelteKit projects |
| **animate-svg** | `/rajnandan1:animate-svg` | Hand-crafted, dependency-free SVG animation, from self-drawing paths to layered scenes |

Claude invokes the five tool skills when relevant. The two always-on skills need no invocation at all.

## Always-on modes

Two skills ship as `SessionStart` modes, active in every session with zero setup. Two `PostToolUse` hooks also validate every image resize and conversion output.

- **kenthompson** governs the shape of code Claude writes. Off for a session: say `stop kenthompson` (or `normal mode`). Off for good: `touch ~/.claude/.kenthompson-off`.
- **remove-slop** applies the slop catalog to all prose Claude writes. Off for a session: say `stop slop mode`. Off for good: `touch ~/.claude/.no-slop-off`.

Both respect `$CLAUDE_CONFIG_DIR`; delete the off-file to turn a mode back on. The skills still work by hand while always-on is off.

## Statusline badges

`hooks/kenthompson-statusline.sh` prints a phosphor-green `[KEN]` and `hooks/no-slop-statusline.sh` an amber `[NO SLOP]` while their mode is active, and nothing when opted out. Claude Code has a single user-owned `statusLine` setting, so wire them in yourself (or ask Claude to):

```bash
# ~/.claude/settings.json
{ "statusLine": { "type": "command", "command": "bash ~/.claude/statusline-command.sh" } }
```

```bash
# ~/.claude/statusline-command.sh
#!/bin/bash
cat >/dev/null   # drain the stdin JSON Claude Code pipes in
hooks="$HOME/.claude/plugins/marketplaces/such-skills/hooks"
printf '%s %s' "$(sh "$hooks/no-slop-statusline.sh" 2>/dev/null)" "$(sh "$hooks/kenthompson-statusline.sh" 2>/dev/null)"
```

## Running kenthompson with ponytail

kenthompson composes with [ponytail](https://github.com/DietrichGebert/ponytail), and the two never argue: ponytail governs how much code exists, kenthompson governs the shape of what survives. Run both and ponytail asks "how little?" while kenthompson asks "what shape?".

kenthompson quotes only verified material: Thompson's chapter in *Coders at Work* (2009), the *IEEE Computer* interview (May 1999), and the 1974 CACM paper with Ritchie. "When in doubt, use brute force" is attributed via Bentley's 1985 CACM column, and the do-one-thing-well doctrine is credited to Doug McIlroy. This plugin is not affiliated with or endorsed by Ken Thompson; it channels documented philosophy and never speaks as him.

## Repository structure

```text
such-skills/
├── .claude-plugin/
│   ├── plugin.json         # the rajnandan1 plugin
│   └── marketplace.json    # the such-skills marketplace (single entry, source "./")
├── skills/                 # seven skills, one dir each, agents/openai.yaml sidecars for Codex
└── hooks/                  # hooks.json, two always-on injectors, two statusline badges, two image validators
```

## Development

Run the repo as a local plugin without installing:

```bash
claude --plugin-dir .
```

Validate before pushing:

```bash
claude plugin validate . --strict
claude plugin validate .claude-plugin/plugin.json --strict
```

The plugin uses an explicit semantic version: bump `version` in `.claude-plugin/plugin.json` and add a `CHANGELOG.md` entry whenever installed users should receive an update.

## Credits

remove-slop merges two MIT-licensed skills: [no-ai-slop](https://github.com/petergyang/no-ai-slop) by [Peter Yang](https://behindthecraft.com) and [stop-slop](https://github.com/hvpandya/stop-slop) by [Hardik Pandya](https://hvpandya.com).

## License

MIT
