<p align="right">
  <a href="https://0rwx.com/">
    <img src="https://img.shields.io/badge/write-0rwx.com-24292f?style=flat-square" alt="write">
  </a>
</p>

# Dotfiles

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

## Ergonomics design

"Gamer" like mouse + keyboard setup with minimal hand travel between devices.
- Typing: both hands on the keyboard
- Navigation: left hand on the keyboard (modifiers/motions), right hand on the mouse

## Docs

- [`_docs/setup.md`](_docs/setup.md)
- [`_docs/cheatsheet.md`](_docs/cheatsheet.md)
