# Setup

Bring these dotfiles onto a fresh desktop or server.

Configs are managed with [GNU stow](https://www.gnu.org/software/stow/) and driven by the `dots` helper in the repo root. The procedure is the same for both roles; only the package set differs.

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

- desktop: `git stow tmux kakoune alacritty niri noctalia fastfetch eza fzf wl-clipboard keyd`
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
./dots sync                      # desktop: every package
./dots sync bash tmux kak bin    # server
```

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

On desktop, customize the output block in `niri/cfg/display.kdl`: `niri msg
outputs` lists the connected output names; replace the sample connector and
resolution/scale with the values for this machine, then remove the `/-` prefix
to enable the block.

Noctalia also stores its GUI-managed settings outside `~/.config`, in
`~/.local/state/noctalia/settings.toml`. `dots` doesn't stow that, so it's
tracked at `_noctalia-state/settings.toml` and linked by hand:

```sh
mkdir -p ~/.local/state/noctalia
ln -sfn ~/dotfiles/_noctalia-state/settings.toml ~/.local/state/noctalia/settings.toml
```

Notes:

- This file is specific to MY machine (wallpaper path, display, font, location).
- GUI edits write through the symlink into the tracked file.

`keyd` (keyboard remapping) also lives outside `~/.config`, in the root-owned
`/etc/keyd/`, so `dots` doesn't stow it. It's tracked at `_keyd/default.conf`
and linked by hand:

```sh
sudo mkdir -p /etc/keyd
sudo ln -sfn ~/dotfiles/_keyd/default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
```

Notes:

- `~` expands before `sudo`, so the link points at the user's `~/dotfiles`.

### keyd mode indicator (noctalia bar widget)

`_noctalia-state/settings.toml` already registers the `izarma/keyd-mode` plugin
(via a path source), enables it, and puts its `mode` widget in the bar. The only
extra step is read access to the keyd control socket:

```sh
sudo usermod -aG keyd "$USER"        # once; log out and back in afterwards
ls -l /var/run/keyd.socket           # should show the keyd group
```

Notes:

- The `keyd` group can inject keystrokes system-wide through the socket; treat
  membership like `wheel`. Fine on single-user machines.
- Without the group (or while keyd is down) the widget stays hidden and the
  service retries every 10 s; nothing else breaks.

`dots` invokes `stow` and treats existing conflicts as errors. If it reports a
conflict, back up or merge the file, then rerun:

```sh
./dots sync <package>
```

## `dots` helper

Manage stow packages from `~/dotfiles`. Run `~/dotfiles/dots` or symlink it into
`~/.local/bin`.

| Command             | What it does                                              |
| ------------------- | --------------------------------------------------------- |
| `dots add <name>`   | Move `~/.config/<name>` into the repo and stow it         |
| `dots drop <name>`  | Unstow packages (repo copies stay untouched)              |
| `dots sync [name]`  | Restow all (or named) packages, pruning obsolete links    |
| `dots list`         | Show packages, layout kind and stow status                |

## Dev notes

The niri mode bindings depend on keyd translating their input keys into F13–F24
chords; the XKB `fkeys:basic_13-24` option makes those keysyms available to niri.
After editing `_keyd/default.conf`, validate and reload it with:

```sh
keyd check ~/dotfiles/_keyd/default.conf
sudo keyd reload
```

Inside a sticky mode, a bare `z` or `c` swaps to the other mode via keyd
`swap()`. The `_noctalia-plugin/keyd-mode` plugin streams `keyd listen` and
turns layer changes into the noctalia bar widget (installed during setup).

The tmux config enables OSC 52 clipboard forwarding; use tmux's
`set-clipboard external` option on untrusted hosts. Kakoune uses `wl-copy` and
`wl-paste` on Wayland, otherwise it writes through tmux or directly to a TTY via
OSC 52. If a bad keyd config leaves the keyboard unusable,
`backspace+escape+enter` kills keyd.
