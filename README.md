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

### Dependencies by role
- servers: `tmux kakoune git stow` + optional `fzf`
- workstation: the above + `alacritty niri noctalia ble.sh eza wl-clipboard fzf`

### Tmux sessions

- `Mod+Return` and SSH logins attach to the first session in (`main`, `main-2`, ...).
  `Mod+Alt+Return` opens Alacritty without tmux. Set `NO_TMUX=1` to skip SSH
  auto-attach; the server must accept that variable.
- `prefix f` picks a project directory with `fzf`; without it, tmux shows the
  session tree. `tmux-sessionizer <dir>` creates or switches to a session for
  that directory without `fzf`.
  Session names follow directory paths: `~/api` becomes `api`, and
  `~/work/api` becomes `work/api`.
- `prefix s` lists sessions; `prefix L` returns to the last one. Sessions
  already attached elsewhere share the same view.
