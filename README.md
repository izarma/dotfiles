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

## Docs

- [`_docs/setup.md`](_docs/setup.md) — install dependencies and stow the configs.
- [`_docs/cheatsheet.md`](_docs/cheatsheet.md) — `dots`, tmux, and nested-SSH reference.
