-- Terminal Color Theme Library
local component = require("component")

local termcolor = {}

-- Pre-defined color themes (foreground, background)
termcolor.themes = {
  classic_green = {fg = 0x00FF00, bg = 0x000000},
  amber = {fg = 0xFFB000, bg = 0x1A1A00},
  white_on_black = {fg = 0xFFFFFF, bg = 0x000000},
  cyan = {fg = 0x00FFFF, bg = 0x001111}
}

-- Apply theme to current screen
function termcolor.setTheme(theme)
  local gpu = component.gpu
  if not gpu then
    return false, "no GPU available"
  end

  local colors = termcolor.themes[theme]
  if not colors then
    return false, "unknown theme"
  end

  gpu.setForeground(colors.fg)
  gpu.setBackground(colors.bg)

  return true
end

-- Set custom colors
function termcolor.setColors(fg, bg)
  local gpu = component.gpu
  if not gpu then
    return false, "no GPU available"
  end

  gpu.setForeground(fg)
  gpu.setBackground(bg)

  return true
end

-- Get current colors
function termcolor.getColors()
  local gpu = component.gpu
  if not gpu then
    return nil, nil
  end

  return gpu.getForeground(), gpu.getBackground()
end

return termcolor
