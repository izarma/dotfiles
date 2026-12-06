# Cheatsheet

## Window and pane keys

Left hand only: hold `Super` for niri, tap `Caps Lock` for the tmux prefix,
hold `Caps Lock` (~300 ms) to toggle caps lock. `C-b` also works unchanged
everywhere, including servers with no keyd.

| Key           | tmux                           | niri                            |
| ------------- | ------------------------------ | ------------------------------- |
| `W A S D`     | focus pane                     | focus window / column           |
| `Alt+WASD`    | —                              | move window / column            |
| `Q` / `E`     | previous / next window         | workspace up / down             |
| `Shift+Q/E`   | —                              | column to workspace up / down   |
| `Tab`         | last window                    | previous workspace              |
| `F`           | zoom pane                      | maximize column                 |
| `Shift+F`     | toggle status bar              | fullscreen                      |
| `R`           | synchronize panes (broadcast)  | next preset width               |
| `Shift+R`     | reload config                  | next preset height              |
| `Shift+WASD`  | —                              | resize window / column          |
| `X`           | close pane (press twice)       | close window (once)             |
| `Shift+X`     | detach (logs out over SSH)     | —                               |
| `T`           | split to the right             | terminal (tmux main)            |
| `Shift+T`     | split below                    | plain Alacritty                 |
| `V`           | window / pane tree             | overview                        |
| `Shift+V`     | popup shell (`exit` closes it) | toggle floating                 |
| `G`           | sessionizer                    | app launcher                    |
| `Shift+G`     | new window                     | empty workspace                 |
| `B`           | copy mode                      | screenshot region               |
| `Shift+B`     | paste buffer                   | screenshot window               |
| `Z`           | resize mode                    | maximize window to edges        |
| `C`           | rearrange mode                 | center visible columns          |
| `` ` ``       | —                              | shortcut inhibitor toggle       |

- `WASD` and arrows both fall through at the edges: left/right to the next
  monitor, up/down to the next workspace.
- Resize: `Super+Shift+WASD` in niri; in tmux, resize mode (`Caps Lock` `Z`),
  where `A` / `W` shrink and `D` / `S` grow. Pane focus stops at edges or
  minimum sizes.

### niri only: `Super+Ctrl`

| Key       | Action                        | Key       | Action             |
| --------- | ----------------------------- | --------- | ------------------ |
| `A` / `D` | consume-or-expel left / right | `S`       | settings           |
| `F`       | expand column to free width   | `Z`       | control center     |
| `C`       | center column                 | `R`       | wallpaper selector |
| `G`       | tabbed column                 | `X`       | lock screen        |
| `V`       | focus floating / tiling       | `Q`       | session menu       |
| `B`       | screenshot screen             |           |                    |

Arrows (`Super+arrows` = focus, `Super+Shift+arrows` = move; at the edge they fall
through to the next monitor/workspace), `Home/End`, `Super+Slash` (hotkey list)
and `Super+Escape` still work.

---

## tmux only

The WASD table above is the prefix grammar — tap `Caps Lock` or press `C-b`,
then the key. Reload the config with `prefix Shift+R`.

### Other prefix chords

| Key        | Action                             |
| ---------- | ---------------------------------- |
| `prefix "` | split below                       |
| `prefix y` | yank visible pane to clipboard    |
| `prefix Y` | yank full scrollback to clipboard |

### Copy mode (`Caps Lock` then `B`)

| Key          | Action                                   |
| ------------ | ---------------------------------------- |
| `WASD`       | move                                     |
| `Shift+WASD` | select                                   |
| `q` / `e`    | half page up / down                      |
| `z`          | previous word                            |
| `x`          | select line                              |
| `v`          | start selection                          |
| `c` / `y`    | copy and exit                            |
| `f`          | exit                                     |

Next word has no key yet; it will be picked together with kakoune's word
motions and mirrored here.

### Resize mode (`Caps Lock` then `Z`)

| Key          | Action                              |
| ------------ | ----------------------------------- |
| `WASD`       | resize (5 columns / 3 rows)         |
| `Shift+WASD` | bigger steps (15 columns / 10 rows) |
| `E`          | spread panes evenly                 |
| `Esc` / `F`  | leave                               |

### Rearrange mode (`Caps Lock` then `C`)

| Key          | Action                                |
| ------------ | ------------------------------------- |
| `WASD`       | swap pane in that direction           |
| `q` / `e`    | push pane into previous / next window |
| `Q` / `E`    | pull pane from previous / next window |
| `,` / `.`    | swap window with previous / next      |
| `r`          | rotate panes                          |
| `b`          | break pane to its own window          |
| `Esc` / `F`  | leave                                 |

Lowercase pushes the current pane into a neighbour, uppercase pulls the
neighbour's pane in. `,` / `.` are the unshifted arrow keys. Stock prefixes
still apply outside the mode: `!` break-pane, `.` move-window, `,`
rename-window, `=` choose-buffer, `m` marks a pane.

Both modes are sticky and client-local; they do not auto-exit. `Esc`, `f`, or
any unbound key leaves, and an unbound key is swallowed rather than typed into
the pane. The status line shows `RESIZE` or `REARRANGE`. `F12` still toggles SSH
passthrough. Leave the mode before using another prefix chord.

### Mouse

tmux defaults: the wheel scrolls, drag selects, dragging a border resizes,
middle-click pastes, right-click opens context menus. On top of that:

- `Alt` + wheel: previous / next window
- `Alt` + middle click: pick a paste buffer
- Ctrl+click a status-bar window: swap it with the marked pane's window
  (`prefix m` marks a pane)

### Sessionizer

| Command                 | Action                                              |
| ----------------------- | --------------------------------------------------- |
| `tmux-sessionizer`      | pick a live session or project dir (depth 2)        |
| `tmux-sessionizer <d>`  | create/switch to a session for `<d>`                |
| `TMUX_SESSIONIZER_DEPTH`| control picker search depth                         |

Session names follow paths: `~/api` → `api`, `~/work/api` → `work/api`, `~` →
`~`.

### Nested over SSH

Interactive SSH logins run `tmux-main`, which reuses a detached `main*` session
or creates one. If another client still holds `main`, you start in your own
session and switch back to `main` with `prefix g`. Logging in from a local tmux
creates a nested session.

- A client attached over SSH shows a red `SSH` label and active-pane border.
- `F12` toggles passthrough to the inner tmux; `OFF` shows in the status line
  while it's on. Tap-`Caps` (or `C-b`) then drives the inner tmux, which needs
  this same `tmux.conf`.
- `C-b C-b` sends the prefix inward.
- To paste the *local* clipboard into a remote pane, use alacritty's paste
  keybind (`Ctrl+Shift+V`); copy goes the other way over OSC 52.
- For a plain shell without tmux: `ssh -t host bash --norc`.

---

## kakoune

In normal mode `WASD` replaces `HJKL`. It is a straight swap, so whatever was on
`w/a/s/d` is now on the matching vim key. `Shift`, `Alt` and `Alt+Shift` follow
the same rule. Arrows still work.

Selection model: moving the cursor always extends the selection; `Space`
collapses it back to a single character at the cursor.

| Move | Extend    | Displaced command now on | Does                 |
| ---- | --------- | ------------------------ | -------------------- |
| `w`  | `W`       | `k`                      | next word            |
| `a`  | `A`       | `h`                      | append               |
| `s`  | `S`       | `j`                      | select regex matches |
| `d`  | `D`       | `l`                      | delete               |

- Examples: `Alt+l` deletes without yanking; `Alt+h` selects the whole object.
- Goto (`g`) and view (`v`) menus also use `WASD`. Last buffer is `g h`; down a
  display line is `g l`. The on-screen menu still lists the stock letters.
- Object keys are unchanged (`Alt+i` then `w` is still "word").
- `Caps Lock` is consumed by keyd (tap = tmux prefix, hold = caps lock), so
  `w/a/s/d` always mean the swapped keys in kakoune.

---

## keyd

Tapping `Caps Lock` injects `C-b`, so it only means the tmux prefix inside tmux.
Outside tmux the injected `C-b` does whatever `C-b` does in the focused app (in
a bare shell it is `backward-char`; in tmux copy mode it is page-up). Holding
`Caps Lock` for ~300 ms toggles caps lock. Use plain `Alt` for app shortcuts.

keyd follows the symlink, so edits to `_keyd/default.conf` are picked up after
`sudo keyd reload`. Validate with `keyd check ~/dotfiles/_keyd/default.conf`.
If a bad config locks the keyboard, `backspace+escape+enter` kills keyd.
