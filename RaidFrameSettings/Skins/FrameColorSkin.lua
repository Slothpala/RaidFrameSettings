--[[
  FrameColor skin for the RaidFrameSettings options window.
  Uses the public FrameColor API (FrameColor.API, version 1).
  The options window lives in the load-on-demand addon RaidFrameSettingsOptions,
  so the skin waits for it to be loaded before applying any colors.
--]]

local API = FrameColor and FrameColor.API
if not API or API.VERSION ~= 1 then
  return
end

local OPTIONS_ADDON = "RaidFrameSettingsOptions"

-- Keys of the dropdowns and sliders inside the option widget templates (see RaidFrameSettingsOptions/Templates).
local DROPDOWN_KEYS = { "dropdown", "flags_dropdown", "point_dropdown", "relative_point_dropdown" }
local SLIDER_KEYS = { "slider", "height_slider", "offset_x_slider", "offset_y_slider" }
local EDITBOX_KEYS = { "editbox" }

-- Widgets of the scroll box that have been colored. The scroll box pools its frames,
-- so released widgets have to be restored on disable as well.
local skinnedWidgets = setmetatable({}, { __mode = "k" })

local options = {
  name = "RaidFrameSettings",
  displayedName = "RaidFrameSettings",
  category = "AddonSkins",
  colors = {
    ["main"] = {
      order = 1,
      name = "Main",
      rgbaValues = API.GetDefaultColor("main"),
    },
    ["background"] = {
      order = 2,
      name = "Background",
      hasAlpha = true,
      rgbaValues = API.GetDefaultColor("background"),
    },
    ["borders"] = {
      order = 3,
      name = "Borders",
      rgbaValues = API.GetDefaultColor("borders"),
    },
    ["controls"] = {
      order = 4,
      name = "Controls",
      rgbaValues = API.GetDefaultColor("controls"),
    },
    ["tabs"] = {
      order = 5,
      name = "Tabs",
      rgbaValues = API.GetDefaultColor("tabs"),
    },
  },
}

local skin, success = API.RegisterSkin(options)
if not success then
  return
end

function skin:OnEnable()
  if C_AddOns.IsAddOnLoaded(OPTIONS_ADDON) then
    self:ApplyColors()
  else
    local function onAddonLoaded(_, addOnName)
      if addOnName == OPTIONS_ADDON then
        self:ApplyColors()
        self:UnregisterFromEvent("ADDON_LOADED", onAddonLoaded)
      end
    end
    self:RegisterForEvent("ADDON_LOADED", onAddonLoaded)
  end
end

function skin:OnDisable()
  if C_AddOns.IsAddOnLoaded(OPTIONS_ADDON) then
    local white = { 1, 1, 1, 1 }
    self:Apply(white, white, white, white, white, 0)
    for widget in pairs(skinnedWidgets) do
      self:SkinWidget(widget, white, white, 0)
    end
    wipe(skinnedWidgets)
  end
end

function skin:ApplyColors()
  local controlsColor = self:GetColor("controls")
  local bordersColor = self:GetColor("borders")
  self:Apply(
    self:GetColor("main"),
    self:GetColor("background"),
    bordersColor,
    controlsColor,
    self:GetColor("tabs"),
    1
  )

  local frame = _G["RaidFrameSettingsOptions"]
  local scrollBox = frame and frame.inset_frame and frame.inset_frame.scroll_box
  if not scrollBox then
    return
  end

  -- The option widgets are acquired from a pool whenever the scroll box updates
  -- (tab change, scrolling, resizing), so color every visible widget after each update.
  local function skinVisibleWidgets()
    scrollBox:ForEachFrame(function(widget)
      self:SkinWidget(widget, controlsColor, bordersColor, 1)
      skinnedWidgets[widget] = true
    end)
  end
  self:HookFunc(scrollBox, "Update", skinVisibleWidgets)
  skinVisibleWidgets()
end

function skin:SkinWidget(widget, color, bordersColor, desaturation)
  -- Title divider line (RaidFrameSettings_HeaderTemplate).
  if widget.divider then
    widget.divider:SetDesaturation(desaturation)
    widget.divider:SetVertexColor(unpack(bordersColor))
  end

  -- Checkboxes (RaidFrameSettings_ToggleTemplate). Only the box, the checkmark keeps its look.
  local toggle = widget.toggle
  if toggle and toggle.GetNormalTexture then
    for _, texture in pairs({
      toggle:GetNormalTexture(),
      toggle:GetPushedTexture(),
    }) do
      texture:SetDesaturation(desaturation)
      texture:SetVertexColor(unpack(color))
    end
  end

  for _, key in ipairs(DROPDOWN_KEYS) do
    local dropdown = widget[key]
    if dropdown and dropdown.Background then
      dropdown.Background:SetDesaturation(desaturation)
      dropdown.Background:SetVertexColor(unpack(color))
    end
  end

  for _, key in ipairs(SLIDER_KEYS) do
    local slider = widget[key]
    if slider then
      for _, texture in pairs(self:GetAllChildRegionsOf(slider, { Texture = true })) do
        texture:SetDesaturation(desaturation)
        texture:SetVertexColor(unpack(color))
      end
    end
  end

  -- Input boxes (InputBoxTemplate: Left, Middle, Right), e.g. "Create new profile".
  for _, key in ipairs(EDITBOX_KEYS) do
    local editBox = widget[key]
    if editBox and editBox.Left and editBox.Middle and editBox.Right then
      self:SkinBox(editBox, color, desaturation)
    end
  end
end

function skin:Apply(mainColor, backgroundColor, bordersColor, controlsColor, tabsColor, desaturation)
  local frame = _G["RaidFrameSettingsOptions"]
  if not frame then
    return
  end

  -- Window border.
  self:SkinNineSliced(frame, mainColor, desaturation)

  -- Backgrounds.
  for _, texture in pairs({
    frame.Bg,
    frame.inset_frame and frame.inset_frame.Bg,
  }) do
    texture:SetDesaturation(desaturation)
    texture:SetVertexColor(unpack(backgroundColor))
  end

  -- Inset border.
  if frame.inset_frame then
    self:SkinNineSliced(frame.inset_frame, bordersColor, desaturation)
  end

  -- Scroll bar.
  if frame.inset_frame and frame.inset_frame.scroll_bar then
    self:SkinCustomScrollBar(frame.inset_frame.scroll_bar, controlsColor, desaturation)
  end

  -- Search box.
  if frame.search_box then
    self:SkinBox(frame.search_box, controlsColor, desaturation)
  end

  -- Tabs.
  if frame.tab_system and frame.tab_system.tabs then
    for _, tab in pairs(frame.tab_system.tabs) do
      self:SkinTabs(tab, tabsColor, desaturation)
    end
  end
end
