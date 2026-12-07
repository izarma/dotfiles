--!nonstrict
-- Bar widget: shows the active keyd layer while a mode is on, hides itself
-- otherwise. Fed by the watcher service through the plugin's shared state.

local GLYPHS = {
  RESIZE = "aspect-ratio",
  REARRANGE = "open-with",
  SYSTEM = "settings",
}

local function render(mode)
  if mode == nil or mode == "" then
    barWidget.setVisible(false)
    return
  end
  barWidget.setVisible(true)
  barWidget.setGlyph(GLYPHS[mode] or "keyboard")
  barWidget.setText(mode)
  barWidget.setColor("error")
  barWidget.setTooltip("keyd layer active - Esc or any unbound key exits")
end

noctalia.state.watch("keyd.mode", render)
render(noctalia.state.get("keyd.mode"))

function update()
  noctalia.setUpdateInterval(60000)
end
