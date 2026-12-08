# Cheatsheet

`Convention: lowercase = key, uppercase = Shift held + key`

## Window and pane keys

- Chord with `Super` for niri
- tap `Caps Lock` for the tmux prefix. (Original `Ctrl+b` tmux prefix remains)

>  hold `Caps Lock` (~300 ms) to toggle actual caps lock.

| Key         | tmux                            | niri (`Super` + key)            |
| ----------- | ------------------------------- | ------------------------------- |
| `w a s d`   | focus pane                      | focus window / column           |
| `q` / `e`   | previous / next window          | workspace up / down             |
| `Tab`       | last window                     | previous workspace              |
| `f` / `F`   | zoom pane / toggle status bar   | maximize column / fullscreen    |
| `r` / `R`   | synchronize panes / reload      | next / previous preset width    |
| `x` / `X`   | close pane (twice) / detach     | close window (once)             |
| `t` / `T`   | split right / split below       | terminal (tmux main)            |
| `Return`    | —                               | plain Alacritty                 |
| `v` / `V`   | window tree / popup shell       | overview                        |
| `g` / `G`   | sessionizer / new window        | app launcher                    |
| `Space`     | —                               | empty workspace                 |
| `b` / `B`   | copy mode / paste buffer        | screenshot region               |
| `z`         | resize mode                     | resize mode                     |
| `c`         | rearrange mode                  | rearrange mode                  |
| `Grave`     | —                               | system menu                     |
| `Esc`       | —                               | shortcut inhibitor toggle       |
| `/`         | —                               | hotkey overlay (lists the modes)|
| `A/D`       | —                               | first / last column             |
| `Home/End`  | —                               | first / last column (alias)     |
| `Print`     | —                               | screenshot region (mouse flow)  |

`Alt+Tab` (recent windows) and `Alt+Grave` (recent windows of the same app) are niri defaults.

### niri modes (keyd)

Tap the entry chord, **release `Super`**, then press the mode keys. Sticky modes
stay on until `Esc` or their own entry letter; any other typing, navigation, function or keypad key
leaves the mode and is swallowed. Modifiers and `Caps Lock` pass through, so
the tmux prefix still works inside a mode. A bare `z` or `c` switches directly
between the two sticky modes; avoid `Super+z`/`Super+c` while a mode is already
active (the chord stacks a second layer - use the bare keys). The hotkey
overlay shows the mode chords, while each entry's title carries the real
letter. While a mode is active the noctalia bar shows `RESIZE`, `REARRANGE` or
`SYSTEM` (see the setup docs).

**Resize** (`Super+z`; `z` or `Esc` exits, `c` switches to rearrange)

| Key       | Action                                |
| --------- | ------------------------------------- |
| `a` / `d` | column width -10% / +10%              |
| `w` / `s` | window height -10% / +10%             |
| `A` / `D`, `W` / `S` | the same, in 30% steps          |
| `r`       | preset window height                  |
| `e`       | expand column to free width           |
| `f`       | maximize window to edges              |

Hold a key to repeat. For big changes use `Super` + right-drag. Fullscreen is
`Super+F` outside the mode.

**Rearrange** (`Super+c`; `c` or `Esc` exits, `z` switches to resize)

| Key       | Action                                       |
| --------- | -------------------------------------------- |
| `w a s d` | move window / column (falls through edges)   |
| `A` / `D` | consume or expel window left / right |
| `q` / `e` | column to workspace up / down                |
| `n` / `m` | column to first / last                        |
| `g`       | tabbed column                                |
| `v`       | toggle floating                              |
| `f`       | focus floating / tiling                      |
| `r`       | center column                                |
| `t`       | center visible columns                       |

**System** (`Super+Grave`, one-shot: one key, then back; expires after 4 s)

| Key | Action              | Key | Action                |
| --- | ------------------- | --- | --------------------- |
| `s` | settings            | `b` | screenshot screen     |
| `c` | control center      | `w` | screenshot window     |
| `t` | theme (wallpapers)  | `d` | display off           |
| `x` | lock screen         |     |                       |
| `q` | session menu        |     |                       |

### Mouse (niri)

| Input                      | Action                                    |
| -------------------------- | ----------------------------------------- |
| `Super` + left-drag        | move window (right-click mid-drag floats) |
| `Super` + right-drag       | resize window                             |
| double-click left/right edge | column expands to full workspace width  |
| double-click top/bottom edge | reset window height to automatic        |
| `Super` + middle-drag      | horiz: scroll view / vert: switch workspace |
| `Super` + wheel            | workspace up / down                       |
| `Super+Shift` + wheel      | focus column right / left                 |
| Top-left hot corner        | overview                                  |
| Drag a window in overview  | move it to another workspace              |

Emergency quit: `Ctrl+Alt+Delete`.

---

## tmux only

Reload the config with `prefix R`.

### Other prefix chords

| Key        | Action                             |
| ---------- | ---------------------------------- |
| `prefix "` | split below (keeps the directory) |
| `prefix %` | split right (keeps the directory) |
| `prefix B` | paste buffer                       |
| `prefix V` | popup shell in the current dir     |
| `prefix y` | yank visible pane to clipboard    |
| `prefix Y` | yank full scrollback to clipboard |

Stock bindings still apply: `p`/`n` previous/next window, `!` break-pane,
`.` move-window, `,` rename-window, `=` choose-buffer, `m` marks a pane.

### Copy mode (`Caps Lock` then `b`)

| Key          | Action                                   |
| ------------ | ---------------------------------------- |
| `wasd`       | move                                     |
| `WASD`       | select                                   |
| `q` / `e`    | half page up / down                      |
| `b`          | previous word                            |
| `x`          | select line                              |
| `v`          | start selection                          |
| `c` / `y`    | copy and exit                            |
| `f`          | exit                                     |

`w` (stock next-word) was remapped to cursor-up, so jump back with `b` or use
the half-pages and `/` `?` search.

### Resize mode (`Caps Lock` then `z`)

| Key          | Action                              |
| ------------ | ----------------------------------- |
| `wasd`       | resize (5 columns / 3 rows)         |
| `WASD`       | bigger steps (15 columns / 10 rows) |
| `e`          | spread panes evenly                 |
| `r` / `R`    | next / previous layout preset       |
| `f`          | zoom pane                           |

### Rearrange mode (`Caps Lock` then `c`)

| Key                   | Action                                |
| --------------------- | ------------------------------------- |
| `wasd`                | swap pane in that direction           |
| `A` / `D` | move the whole window left / right    |
| `q` / `e`             | push pane into previous / next window |
| `Q` / `E` | pull pane from previous / next window |
| `r`                   | rotate panes                          |
| `b`                   | break pane to its own window          |

Lowercase pushes the current pane into a neighbour, uppercase pulls the
neighbour's pane in.

Both modes are sticky and client-local; they do not auto-exit, and they leave
the same way niri's do: the entry key (`z` in resize, `c` in rearrange) or `Esc`
leaves, and `c` / `z` swap to the other mode. Any unbound key also leaves and
is swallowed rather than typed into the pane. The status line shows `RESIZE` or `REARRANGE`. Leave the mode before using another prefix chord.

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
  keybind (`Ctrl+V`); copy goes the other way over OSC 52.
- For a plain shell without tmux: `ssh -t host bash --norc`.

---

## kakoune

In normal mode `wasd` replaces `hjkl` with a crossed swap: each `w/a/s/d` maps
to the matching `hjkl` key with its case flipped, so lowercase extends the
selection and uppercase moves. Extending by default is intentional; `Space`
collapses the selection back to the cursor. Arrows still work.

| Extend | Move | Displaced command now on | Does                 |
| ------ | ---- | ------------------------ | -------------------- |
| `w`    | `W`  | `k`                      | next word            |
| `a`    | `A`  | `h`                      | append               |
| `s`    | `S`  | `j`                      | select regex matches |
| `d`    | `D`  | `l`                      | delete               |

- Examples: `Alt+l` deletes without yanking; `Alt+h` selects the whole object.
- Goto (`g`) and view (`v`) menus also use `wasd`. Last buffer is `g h`; down a
  display line is `g l`. The on-screen menu still lists the stock letters.
- Object keys are unchanged (`Alt+i` then `w` is still "word").
- Since keyd consumes `Caps Lock`, `w/a/s/d` always mean the swapped keys in
  kakoune.

### Commands

| Key / command  | Action                                              |
| -------------- | --------------------------------------------------- |
| `#`            | toggle comment on the selection (all filetypes)     |
| `:find <name>` | open a file via live menu completion (rg/find)      |
| `:grep`        | search (rg if installed, else grep)                 |
| `:git <sub>`   | `blame` / `status` / `log`                          |
| `:new`         | second client of this session (tmux/niri window)    |
| `:ide [name]`  | two-pane layout: `main` + `tools` for grep/make     |

Git gutter and `.editorconfig` apply automatically on open/save when their
binaries are available.

---

## keyd

Outside tmux, the `C-b` injected by tap-`Caps Lock` is sent to the focused app
(e.g. `backward-char` in a bare shell, page-up in tmux copy mode). Use plain
`Alt` for app shortcuts.

keyd also handles the three niri mode entries. If it is unavailable, those
chords trigger a warning; other `Super` bindings continue to work.
