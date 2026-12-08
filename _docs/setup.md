# Setup

Bring these dotfiles onto a fresh desktop or server. Configs are linked into place with [GNU stow](https://www.gnu.org/software/stow/) through the `dots` helper in the repo root.

> Requirements: tmux ≥ 3.2.

---

## 1. Clone the repo

```sh
git clone https://github.com/izarma/dotfiles.git ~/dotfiles
```

The scripts expect `~/dotfiles`. `DOTFILES` overrides the repo path, `TARGET` the home directory to link into.

---

## 2. Install dependencies

Install with your package manager:

- desktop: `git stow tmux kakoune alacritty niri noctalia fastfetch eza fzf wl-clipboard keyd`
- server: `git stow tmux kakoune` (add `fzf` for the interactive sessionizer)

Optional:

- `ble.sh` (prompt/completion enhancements), loaded from `/usr/share/blesh/ble.sh`.
- `notify-send` (libnotify) and a notification daemon, to be notified when long commands finish.

---

## 3. Link the configs

```sh
cd ~/dotfiles
./dots sync                      # desktop: everything
./dots sync bash tmux kak bin    # server
```

Each folder links to `~/.config/<name>`, except `bash` (`~/`) and `bin` (`~/.local/bin`). Folders starting with `_` are not linked.

If stow reports a conflict, back up or merge the file, then run `./dots sync <name>`. For other commands, see `./dots --help`.

---

## 4. Desktop only

### Display

In `niri/cfg/display.kdl`, set your output name (`niri msg outputs` lists them), resolution and scale, then remove the `/-` prefix.

### Noctalia settings

`dots` doesn't link files under `~/.local/state`:

```sh
mkdir -p ~/.local/state/noctalia
ln -sfn ~/dotfiles/_noctalia-state/settings.toml ~/.local/state/noctalia/settings.toml
```

This file holds my wallpaper, display, font and location. Changes made in the Noctalia GUI are written back into the repo.

### keyd

`dots` doesn't link files under `/etc`:

```sh
sudo mkdir -p /etc/keyd
sudo ln -sfn ~/dotfiles/_keyd/default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
```

### Mode indicator

The Noctalia settings above add a bar widget that shows the active niri mode. It needs access to the keyd socket:

```sh
sudo usermod -aG keyd "$USER"        # log out and back in afterwards
ls -l /var/run/keyd.socket           # should show the keyd group
```

Members of the `keyd` group can inject keystrokes system-wide, so treat it like `wheel`. Without access the widget stays hidden and retries every 10 s.

---

## Dev notes

After editing `_keyd/default.conf`:

```sh
keyd check ~/dotfiles/_keyd/default.conf
sudo keyd reload
```

If a bad keyd config leaves the keyboard unusable, `Backspace+Esc+Enter` kills keyd.

niri modes work by keyd sending `F13`–`F24` combinations. The `fkeys:basic_13-24` option in `niri/cfg/input.kdl` lets niri see those keys.

**Clipboard:** programs inside tmux can set your clipboard through the terminal ([OSC 52](https://github.com/tmux/tmux/wiki/Clipboard)). On untrusted hosts, use `set-clipboard external` to stop that. Kakoune uses `wl-copy`/`wl-paste` on Wayland, otherwise it copies through tmux or OSC 52.
