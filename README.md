<h1>
  Dotfiles
  <a href="https://0rwx.com/"><img src="https://0rwx.com/static/AI-W-dark.svg" alt="0rwx" width="40" height="40" align="right"></a>
</h1>

Shared configuration for my Linux systems (CachyOS desktop/headless servers).

## Tooling

| Layer       | Tool            |
| ----------- | --------------- |
| Shell       | bash            |
| Multiplexer | tmux            |
| Editor      | kakoune         |
| Terminal    | alacritty       |
| Compositor  | niri + noctalia |
| Input       | keyd            |

## Ergonomics Design

Mouse in the right hand, keys in the left, and typing stays two-handed, for "Gamer" like ergonomics.

1. **Left hand only.** Every chord and every mode key sits on the left side
   (`Q`-`T`, `A`-`G`, `Z`-`B`, `Tab`, `Space`, `Grave`, `Esc`, `Shift`); the right hand
   stays on the mouse. Rare actions may use far keys, but modes never do.
2. **One letter, one idea**, across niri, tmux and their modes: `WASD` direction,
   `Q`/`E` previous/next, `F` full size, `R` presets, `X` close, `T` new
   terminal/split, `V` view, `G` go/launch, `B` capture, `Z` resize mode,
   `C` rearrange mode.
3. Anything that would need `Ctrl`, `Shift` or `Alt` is a mode key or a mouse action.

## Documentation

- [Setup](_docs/setup.md)
- [Cheatsheet](_docs/cheatsheet.md)
