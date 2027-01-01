# AGENTS.md

Source repo for Noctalia v5 desktop-shell plugins written in Luau. No build step, tests or CI.

## Layout

- `IDEA.md`: scope; read before adding a plugin. Its "Current state" table is outdated.
- `README.md`: usage and conventions.
- `catalog.toml`: plugin index read by the store.
- `radio-player/`: internet radio via `mpv`. `service.luau` owns playback, favorites and search; `panel.luau` and `widget.luau` are UI only.
- `codexbar-meter/`: fork of an upstream plugin, showing AI usage from the `codexbar` CLI. `bar_widget.luau` fetches the data; `panel.luau` displays it.
- `emacs-submap/`: bar icon shown while Umbriel's `emacs` submap is active.

Each plugin has a `plugin.toml` manifest, `translations/` and its own `AGENTS.md`. Read that file before editing the plugin.

## Commands

Verified, offline, from the repo root:

- `noctalia plugins lint .` checks manifests and declared settings.

Unverified; these act on the running shell (`<id>` is the `id` in `plugin.toml`):

- `noctalia msg plugins source add <name> path <repo-path>`
- `noctalia msg plugins enable <id>`
- `noctalia msg plugin <id>:radio-service all status` (writes to the log)
- `noctalia msg plugin <id>:bar all refresh`

## Conventions

- Directory name = the plugin id part after `/`.
- Keep `catalog.toml` and `plugin.toml` metadata in sync, especially `version` and `plugin_api`.
- Use the lowest `plugin_api` that covers the features used.
- Setting labels are translation keys; add them to `translations/en.json`.
- One purpose per plugin, no shared framework, no v4 code.
- Record non-obvious behavior and past bugs in the plugin's `AGENTS.md`.
- Do not guess API signatures: https://docs.noctalia.dev/noctalia/plugins/development/

## Pitfalls

- Entry ids must be unique across the whole plugin; a duplicate drops the plugin.
- With a `path` source, `.luau` edits hot-reload live. Manifest changes need a config reload or disable/enable.
- Panel scripts unload on close; keep long-running work in a service.
- `runAsync` with a callback has a timeout. Launch `mpv` without a callback.
- Never use `pkill -f` or `pgrep -f` for the player; it tracks a PID file.
- In `codexbar-meter`, the bar and panel duplicate helpers such as `windowsFor`; change both.
- `codexbar-meter/translations/tr.json` lacks the bar order and priority keys.
