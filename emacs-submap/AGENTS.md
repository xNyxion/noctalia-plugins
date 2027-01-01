# emacs-submap

Bar indicator for the Umbriel `emacs` submap (`widget.luau`, no service, no settings).

- The submap is defined in Doomforge: `Codex/Umbriel/umbriel.org`, keybinds block. The tooltip repeats its keys; change both together.
- The stream sends `submap` events with the submap name, or nil outside a submap.
- Test: `umbriel msg submap emacs`, then `umbriel msg submap reset`.
