# Dotfiles

Purpose is to drive and keep common configs for linux tooling across
- CachyOS (niri + noctalia) workstation
- Headless servers

## The workflow contract

One editor, one multiplexer, one palette, one clipboard, across workstations & servers.

| Layer      | Tool                | target      |
| ---------- | ------------------- | ----------- |
| Terminal   | alacritty           | workstation |
| Multiplexer| tmux                | both        |
| Editor     | kakoune             | both        |
| Shell      | bash                | both        |
| Compositor | niri + noctalia     | workstation |

### Session `main`

- Workstation: `Mod+Return` opens alacritty attached to tmux session `main`
  (created on first use). `Mod+Alt+Return` opens a bare alacritty.
- Servers: ssh login auto-attaches to tmux session `main`.

### Project sessions

Run `tmux-sessionizer` to choose a non-hidden directory in `$HOME` with `fzf`,
or pass a directory as its argument. Each directory gets a reusable session named
after its basename; running the command again attaches or switches to it.
