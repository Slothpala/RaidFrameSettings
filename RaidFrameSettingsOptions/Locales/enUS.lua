local addonName = ...

local L = LibStub("AceLocale-3.0"):NewLocale(addonName, "enUS", true, true)

-- Categories.
L["general_settings"] = "General"
L["text_settings"] = "Text"
L["aura_frame_settings"] = "Auras"
L["profiles_settings"] = "Profiles"

-- Titles.
L["title_colors"] = "Colors"
L["textures"] = "Textures"
L["fonts"] = "Fonts"
L["blizzard_settings_unit_frames"] = "Unit Frames"
L["title_name"] = "Name"
L["title_status"] = "Status"

-- Settings.
L["health_bar_fg"] = "Health bar foreground"
L["health_bar_bg"] = "Health bar background"
L["power_bar_fg"] = "Power bar foreground"
L["power_bar_bg"] = "Power bar background"

L["option_font"] = "Font"
L["option_player_color"] = "Player Color"
L["option_npc_color"] = "NPC Color"
L["option_anchor"] = "Position"

L["border_color"] = "Border color"

L["option_power_bars"] = "Power Bars"
L["option_show"] = "Show"
L["option_hide"] = "Hide"
L["option_healer_only"] = "Only Healers"
L["option_darkening_factor"] = "Darkening Factor"
L["option_disabled"] = "Disabled"
L["option_dispellable_by_me"] = "Dispellable By Me"
L["option_show_all"] = "Show All"

-- Display Health
L["option_health_text_display_mode"] = "Display Health Text"
L["option_health_none"] = "None"
L["option_health_health"] = "Health Remaining"
L["option_health_lost"] = "Health Lost"
L["option_health_perc"] = "Health Percentage"


-- Color Options.
L["class"] = "Class"
L["class_gradient"] = "Gradient Class"
L["static"] = "Static"
L["static_gradient"] = "Gradient Static"
L["health_value"] = "HP Value"
L["power_type"] = "Power Type"
L["power_type_gradient"] = "Gradient Power Type"
L["class_to_health_value"] = "Class -> HP Value"

-- Colors.
L["static_color"] = "Color"
L["gradient_start"] = "Gradient Start"
L["gradient_end"] = "Gradient End"

-- CVars
L["display_pets"] = "Display Pets"
L["display_aggro_highlight"] = "Display Aggro Highlight"
L["display_incoming_heals"] = "Display Incoming Heals"
L["display_main_tank_and_assist"] = "Display Main Tank and Assist"
L["center_big_defensive"] = "Center Big Defensives"
L["dispellable_debuff_indicator"] = "Dispellable Debuff Indicator"
L["dispellable_debuff_color"] = "Dispellable Debuff Color"

-- Anchors
L["to_frames"] = "to frames"
L["offset_x"] = "Offset x"
L["offset_y"] = "Offset y"
L["frame_point_top_left"] = "Top Left"
L["frame_point_top"] = "Top"
L["frame_point_top_right"] = "Top Right"
L["frame_point_right"] = "Right"
L["frame_point_bottom_right"] = "Bottom Right"
L["frame_point_bottom"] = "Bottom"
L["frame_point_bottom_left"] = "Bottom Left"
L["frame_point_left"] = "Left"
L["frame_point_center"] = "Center"

-- Font Settings.
L["outline"] = "Outline"
L["thick"] = "Thick"
L["monochrome"] = "Monochrome"
L["slug"] = "Slug"
L["font_height"] = "Height"
L["text_horizontal_justification"] = "Horizontal Justification"
L["text_horizontal_justification_option_left"] = "Left"
L["text_horizontal_justification_option_center"] = "Center"
L["text_horizontal_justification_option_right"] = "Right"
L["text_vertical_justification"] = "Vertical Justification"
L["text_horizontal_justification_option_top"] = "Top"
L["text_horizontal_justification_option_middle"] = "Middle"
L["text_horizontal_justification_option_bottom"] = "Bottom"
L["max_length"] = "Length"
L["hide_surname"] = "Hide Surname"

-- Modules.
L["clean_borders"] = "Clean Highlight"
L["role_icon"] = "Role Icon"
L["role_icon_slection"] = "Show role icon for"
L["role_icon_scale"] = "Role Icon Scale"
L["unit_group_role_tank"] = "Tank"
L["unit_group_role_heal"] = "Heal"
L["unit_group_role_dps"] = "DPS"
L["raid_mark_pos"] = "Raid Mark Position"
L["raid_mark_scale"] = "Raid Mark Scale"
L["settings_text_solo_frame"] = "Display when solo"
L["out_of_range_alpha"] = "Out of Range Alpha"

-- Auras
L["title_buffs"] = "Buffs"
L["title_debuffs"] = "Debuffs"
L["aura_border_color"] = "Border Color"
L["aura_border_size"] = "Border Size"
L["aura_show_countdown_numbers"] = "Show Countdown"
L["aura_show_dispel_type_border"] = "Debuff Type Border"
L["title_big_defensive"] = "Big Defensives"
L["aura_indicator_scale"] = "Indicator Scale"

-- Profiles
L["profiles_header_1"] = "Profiles - Current Profile:"
L["create_profile"] = "Create new profile"
L["reset_profile"] = "Reset profile"
L["delete_profile"] = "Delete profile"
L["copy_profile"] = "Copy profile"
L["party_profile"] = "Party"
L["raid_profile"] = "Raid"
L["arena_profile"] = "Arena"
L["battleground_profile"] = "Battleground"

-- Import / Export
L["export_profile"] = "Export Profile"
L["import_profile"] = "Import Profile"
L["label_export"] = "Share"
L["label_import"] = "Import"
L["import_hint"] = "Paste an import string below and click Import."
L["export_hint"] = "Press Ctrl+A to select all, then Ctrl+C to copy."
L["import_empty_string_error"] = "Import failed: The input is empty."
L["import_decoding_failed_error"] = "Import failed: Could not decode the string."
L["import_decompression_failed_error"] = "Import failed: Could not decompress the data."
L["import_deserialization_failed_error"] = "Import failed: The data is invalid."
L["import_success"] = "Profile imported successfully."

-- Indicators
L["indicator_settings"] = "Indicators"
L["indicator_size"] = "Indicator Size"
L["indicator_cooldown_text_size"] = "Cooldown Text Size"
L["indicator_show_cooldown"] = "Show Cooldown"
L["indicator_cooldown_reverse"] = "Reverse Cooldown"
L["indicator_cooldown_draw_edge"] = "Draw Edge"
L["indicator_cooldown_draw_swipe"] = "Draw Swipe"
L["indicator_cooldown_draw_bling"] = "Draw Bling"
L["indicator_click_to_assign"] = "Click to assign a spell"
L["indicator_visibility_title"] = "Indicator Visibility"
L["indicator_visibility_mode"] = "Show Indicator"
L["indicator_visibility_present"] = "When Present"
L["indicator_visibility_missing"] = "When Missing"
L["indicator_visibility_both"] = "Present and Missing"
L["indicator_visibility_current"] = "Visibility: %s"
L["indicator_left_click_assign"] = "Left Click: Assign spell"
L["indicator_right_click_visibility"] = "Right Click: Change visibility"
L["indicator_clear"] = "Clear"
L["indicator_no_spell"] = "Empty"
L["indicator_hide_default_buffs"] = "Hide Default Buffs"
L["indicator_preview_options"] = "Indicator Options"
L["indicator_position_topleft"] = "Top Left"
L["indicator_position_left"] = "Left"
L["indicator_position_bottomleft"] = "Bottom Left"
L["indicator_position_top"] = "Top"
L["indicator_position_bottom"] = "Bottom"
L["indicator_position_topright"] = "Top Right"
L["indicator_position_right"] = "Right"
L["indicator_position_bottomright"] = "Bottom Right"

-- Labels
L["label_create"] = "Create"
L["label_reset"] = "Reset"
