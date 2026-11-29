<h1>
  Dotfiles
  <a href="https://0rwx.com/"><img src="https://0rwx.com/static/AI-W-dark.svg" alt="0rwx" width="40" height="40" align="right"></a>
</h1>

Purpose is to drive and keep common configs for linux tooling across
- CachyOS workstation
- Headless servers

## Workflow contract

One editor, one multiplexer, one palette, one clipboard, across workstations & servers.

| Layer       | Tool            | target      |
| ----------- | --------------- | ----------- |
| Shell       | bash            | both        |
| Multiplexer | tmux            | both        |
| Editor      | kakoune         | both        |
| Terminal    | alacritty       | workstation |
| Compositor  | niri + noctalia | workstation |
| Input       | keyd            | workstation |

## Ergonomics design

"Gamer" like mouse + keyboard setup with minimal hand travel between devices.
- Typing: both hands on the keyboard
- Navigation: left hand on the keyboard (modifiers/motions), right hand on the mouse

## Docs

- [`_docs/setup.md`](_docs/setup.md)
- [`_docs/cheatsheet.md`](_docs/cheatsheet.md)
