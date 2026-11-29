# Setup

Bring these dotfiles onto a fresh workstation or server.

Configs are managed with [GNU stow](https://www.gnu.org/software/stow/) and
driven by the `dots` helper in the repo root. The procedure is the same for both roles; only the package set differs.

> Requirements: tmux ≥ 3.2.

---

## 1. Clone the repo

```sh
cd ~
git clone https://github.com/izarma/dotfiles.git ~/dotfiles
```

The repo must be at `~/dotfiles` (the scripts and stow targets assume this).
Set `DOTFILES` or `TARGET` to use another location.

---

## 2. Install dependencies

Install with your package manager:

- workstation: `git stow tmux kakoune alacritty niri noctalia fastfetch eza fzf wl-clipboard`
- server: `git stow tmux kakoune` (add `fzf` for the interactive sessionizer)

Notes:

- `ble.sh` (prompt/completion enhancements) is optional; it is loaded only if
  `/usr/share/blesh/ble.sh` exists.
- `notify-send` (libnotify) and a notification daemon are needed for long-command
  notifications.

---

## 3. Stow the configs

```sh
cd ~/dotfiles
./dots sync                      # workstation: every package
./dots sync bash tmux kak bin    # server
```

`sync` restows all (or the named) packages into place:

| Package      | Lands at                          |
| ------------ | --------------------------------- |
| `bash`       | `~/.bashrc`, `~/.bash_profile`, `~/.bash_logout` |
| `bin`        | `~/.local/bin/`                   |
| `tmux`       | `~/.config/tmux/tmux.conf`        |
| `kak`        | `~/.config/kak/kakrc`             |
| `alacritty`  | `~/.config/alacritty/`            |
| `fastfetch`  | `~/.config/fastfetch/`            |
| `niri`       | `~/.config/niri/`                 |
| `noctalia`   | `~/.config/noctalia/`             |

Noctalia also stores its GUI-managed settings outside `~/.config`, in `~/.local/state/noctalia/settings.toml`. `dots` doesn't stow that, so
it's kept in the repo at `_noctalia-state/settings.toml` and linked by hand. 
> This file is specific to MY machine (wallpaper path, display, font, location).

```sh
mkdir -p ~/.local/state/noctalia
ln -sfn ~/dotfiles/_noctalia-state/settings.toml ~/.local/state/noctalia/settings.toml
```

GUI edits write through the symlink into the tracked file.

`dots` invokes `stow` and treats existing conflicts as errors. If it reports a
conflict, back up or merge the file, then rerun:

```sh
./dots sync <package>
```
