# x0c/homebrew-tap

Homebrew tap repository for `x0c/tap`, publishing CLI formulae (`Formula/`), macOS app casks (`Casks/`), legacy aliases (`Aliases/`), and cask rename mappings (`cask_renames.json`).

## Repository Layout

- `Formula/` — Homebrew formulae (`agent-auto-model`, `agent-dbctl`, `agentflex`, `corral`, `disksweep`, `pickup` deprecated redirect, `standup-reminder`, `subswap`).
- `Casks/` — Apple-signed, notarized macOS app casks (`agentsync`, `bluebird`, `corral-mac`, `neateditor`, `neatmonitor`, `neatpaste`, `neatswitch`, `neatwebapp`).
- `Aliases/` — Legacy formula aliases (`pickup`, `session-continue`).
- `cask_renames.json` — Historical cask token renames (`handy-switch` -> `neatswitch`, `mac-resource-monitor` -> `neatmonitor`).
- `README.md` / `README.zh-CN.md` — Bilingual install instructions kept in sync with active formulae and casks.

## Maintenance Rules

- **Version & SHA256 updates**: Always compute `sha256` from the actual published release tarball or DMG before updating a formula or cask; never guess or leave stale checksums.
- **Corral naming**: Always document `x0c/tap/corral` (fully qualified) because `homebrew-core` already has an unrelated `corral` formula. Keep `pickup` only as a deprecated redirect.
- **Self-updating casks**: Do not recommend `--force` for routine upgrades of Sparkle-enabled apps; document `--adopt` for migrating an existing DMG install.
- **Validation before push**: Run `brew audit --strict` (or `ruby -c` on modified `.rb` files) to confirm syntax and formula/cask validity, then verify `README.md` and `README.zh-CN.md` match any added, renamed, or removed tokens.
- **No secrets or local paths**: This is a public repository. Keep personal paths, private remotes, and internal hostnames out of all files and commit messages.
