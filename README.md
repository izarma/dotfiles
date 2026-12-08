<h1>
  Dotfiles
  <a href="https://0rwx.com/"><img src="https://0rwx.com/static/AI-W-dark.svg" alt="0rwx" width="40" height="40" align="right"></a>
</h1>

Shared configuration for my Linux systems (CachyOS desktop/headless servers).

## Tooling

| Layer       | Tool            |
| ----------- | --------------- |
| Shell       | bash            |
| Multiplexer | tmux            |
| Editor      | kakoune         |
| Terminal    | alacritty       |
| Compositor  | niri + noctalia |
| Input       | keyd            |

## Ergonomics Design

"Gamer" like: the right hand can stay on the mouse while the left drives windows and panes. Typing uses both hands.

Where possible:

- keys sit on the left side of the keyboard
- a letter means the same thing in niri and tmux
- a mode or the mouse replaces extra modifier keys

## keyd

[keyd](https://github.com/rvaiya/keyd) turns a `Caps Lock` tap into `Ctrl+b` everywhere, so outside tmux the focused app receives it.

It also runs the niri modes. Without it, their shortcuts only show a warning; other `Super` shortcuts still work.

## Documentation

- [Setup](_docs/setup.md)
- [Cheatsheet](_docs/cheatsheet.md)
