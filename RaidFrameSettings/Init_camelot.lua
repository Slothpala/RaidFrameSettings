-- WoW Forever (camelot) specific environment configurations.
local addon_name, private = ...
local addon = _G[addon_name]

-- WOW_PROJECT_CAMELOT is only defined on the WoW Forever client.
if WOW_PROJECT_CAMELOT == nil or WOW_PROJECT_ID ~= WOW_PROJECT_CAMELOT then
  return
end

private.game_version = "camelot"

--- Get the game version the addon is running on.
---@return string game_version "retail" or "camelot" (WoW Forever).
function addon.GetGameVersion()
  return private.game_version
end
