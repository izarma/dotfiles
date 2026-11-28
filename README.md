# Dotfiles

Purpose is to drive and keep common configs for linux tooling across
- CachyOS (niri + noctalia) workstation
- Headless servers

## The workflow contract

One editor, one multiplexer, one palette, one clipboard, across workstations & servers.

| Layer       | Tool            | target      |
| ----------- | --------------- | ----------- |
| Shell       | bash            | both        |
| Multiplexer | tmux            | both        |
| Editor      | kakoune         | both        |
| Terminal    | alacritty       | workstation |
| Compositor  | niri + noctalia | workstation |

### Tmux sessions

Main
- Workstation: `Mod+Return` opens alacritty attached to tmux session `main`
  (created on first use). `Mod+Alt+Return` opens a bare alacritty.
- Servers: ssh login auto-attaches to tmux session `main`.

### Dependencies by role
- servers: `tmux kakoune git stow` (bash is the login shell)
- workstation: the above + `alacritty niri noctalia ble.sh eza wl-clipboard`
