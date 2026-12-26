# nyx/codexbar-meter

Fork of `salemsayed/codexbar-meter` 1.1.0 (community-plugins, MIT).

Changes against upstream:

- Plugin and panel ids renamed to `nyx/codexbar-meter`.
- `bar_widget.luau`, `providerSegment`: a window titled `Balance <amount>` shows
  only the amount in the bar (no progress bar, no percentage).

The titles come from `~/.local/bin/codexbar-widget`, set as the `codexbarPath`
plugin setting. The wrapper is not part of this repository.
