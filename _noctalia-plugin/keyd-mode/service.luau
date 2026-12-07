--!nonstrict
-- Headless service: streams `keyd listen` and publishes the active keyd layer
-- to the plugin's shared state. The bar widget (widget.luau) watches it.
--
-- Requires read access to the keyd control socket: add your user to the
-- `keyd` group and log in again. If the socket is unreachable, this service
-- retries every 10 s, so the indicator recovers on its own.

local LABELS = {
  resize = "RESIZE",
  rearrange = "REARRANGE",
  system = "SYSTEM",
}

local stack = {} -- active mode layers, most recently activated last
local streaming = false

local function publish()
  local top = stack[#stack]
  noctalia.state.set("keyd.mode", top and LABELS[top] or "")
end

local function onLine(line)
  line = line:gsub("%s+", "")
  local sign, name = line:match("^([%+%-])(.+)$")
  if sign == nil or LABELS[name] == nil then
    -- ignore "/layout" banners and modifier layers (meta, alt, shift, ...)
    return
  end
  if sign == "+" then
    for i = 1, #stack do
      if stack[i] == name then
        return
      end
    end
    stack[#stack + 1] = name
  else
    for i = 1, #stack do
      if stack[i] == name then
        table.remove(stack, i)
        break
      end
    end
  end
  publish()
end

local function connect()
  -- A string command runs through /bin/sh -c.
  streaming = noctalia.runStream("keyd listen", onLine)
end

function update()
  noctalia.setUpdateInterval(10000)
  if not streaming then
    connect()
  end
end

connect()
