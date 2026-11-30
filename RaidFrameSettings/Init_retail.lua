-- Retail specific environment configurations.
local addon_name, private = ...
local addon = _G[addon_name]

if WOW_PROJECT_ID ~= WOW_PROJECT_MAINLINE then
  return
end

private.game_version = "retail"

--- Get the game version the addon is running on.
---@return string game_version "retail" or "camelot" (WoW Forever).
function addon.GetGameVersion()
  return private.game_version
end
