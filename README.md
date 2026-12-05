<h1>
  Dotfiles
  <a href="https://0rwx.com/"><img src="https://0rwx.com/static/AI-W-dark.svg" alt="0rwx" width="40" height="40" align="right"></a>
</h1>

Purpose is to drive and keep common configs for linux tooling across
- CachyOS desktop
- Headless servers

## Workflow contract

One editor, one multiplexer, one palette, one clipboard, across desktops & servers.

| Layer       | Tool            | target  |
| ----------- | --------------- | ------- |
| Shell       | bash            | both    |
| Multiplexer | tmux            | both    |
| Editor      | kakoune         | both    |
| Terminal    | alacritty       | desktop |
| Compositor  | niri + noctalia | desktop |
| Input       | keyd            | desktop |

## Ergonomics design

"Gamer" like mouse + keyboard setup with minimal hand travel between devices.
- Typing: both hands on the keyboard
- Navigation: left hand on the keyboard (modifiers/motions), right hand on the mouse

### One grammar

One set of keys drives every layer. The left hand picks the scope — hold `Super`
for niri, tap `Caps Lock` for tmux — and the other fingers then do the same
thing, with `Shift` resizing and `Alt` moving. `WASD` is direction
everywhere — tmux, niri and kakoune normal mode. Burst adjustments go modal
instead of chording: tmux `prefix z` / `prefix c` open sticky resize /
rearrange modes.

### Design basis

Natively, tapping `Caps Lock` toggles caps lock and holding it does nothing, so
both are free to remap. keyd's `timeout()` gives the tap/hold split: tapping
`Caps Lock` injects `C-b` (the oneshot tmux prefix), and holding it for a short
while toggles caps lock. The tmux prefix bindings then handle the chords.

## Docs

- [`_docs/setup.md`](_docs/setup.md)
- [`_docs/cheatsheet.md`](_docs/cheatsheet.md)
