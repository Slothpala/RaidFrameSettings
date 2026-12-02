# **Changelog**
### Version [4.7.1] - 2026-12-02
#### Updated
* Updated the supported interface version to 120107.
* RaidFrameSettings.toc -> added the missing interface version 120105.

### Version [4.7.0] - 2026-11-30
#### Added
* FrameColor skin: The RaidFrameSettings options window can now be colored with FrameColor. The skin shows up in the FrameColor options (/fc) under "Addon Skins" and offers the colors Main (window border), Background, Borders (inner border and the divider lines below the category titles), Controls (scroll bar, dropdowns, sliders, checkboxes, input boxes and the search box) and Tabs. It follows the leading colors of the FrameColor Color Manager.
* Options: Added a search box to the General and Text tabs. It filters the options by name while typing, keeps the category title of every match and shows the whole category when its title matches. The search is cleared when switching tabs.
* WoW Forever: Added the option "Hide Surname" to the Name settings in the Text tab. When enabled, the raid frames only show the first name of characters with a surname. Custom nicknames are always shown as they are. The option is only shown on WoW Forever.

### Version [4.6.7] - 2026-11-01
#### Updated
* Updated the supported interface version to 120105.

### Version [4.6.6] - 2026-09-20
#### Fixes
* ProfileLoader and the profile options: Fixed the "attempt to call a nil value" error on login on clients that removed the global GetSpecialization and GetSpecializationInfoForClassID. Both are now read from the C_SpecializationInfo namespace, with a fallback to the globals for older clients.
* ProfileLoader and the profile options: Characters without a specialization, for example below level 10, no longer error and fall back to a shared profile set instead.
#### Updated
* Added 16001 as supported Interface version.

### Version [4.6.5] - 2026-09-20
#### Fixes
* Modules Font_Name, Font_Status, AuraIndicators and RoleIcon: Fixed the Lua errors that fired on arena, LFR and premade raid frames when the frame width, the frame height or the assigned group role came back as a secret value. These values are now checked with issecretvalue and fall back to the default behavior instead of erroring. Fix by @hasuwini77.
#### Updated
* Updated the Traditional Chinese (zhTW) translation by @BlueNightSky: added the missing strings for the out of range alpha, the Auras category and the profile import/export windows.

### Version [4.6.4] - 2026-08-09
#### Fixes
* Module PowerBarForeground_Texture: Removed the is_power_bar_shown check as an underlying function "CompactUnitFrame_GetOptionDisplayPowerBar" is now of local scope.
#### Updated
* Updated the supported interface version to 120100.

### Version [4.6.3] - 2026-06-21
#### Updated
* Updated the supported interface version to 120007.

### Version [4.6.2] - 2026-04-24
#### Updated
* Updated the supported interface version to 120005.

### Version [4.6.1] - 2026-04-23
#### Fixes
* Fixed font flag handling for the Name and Status text modules to avoid SetFont errors with invalid flag combinations.

#### Added
* Added support for the SLUG font flag in the text settings options.

### Version [4.6.0] - 2026-04-22
#### Fixes
* Removed all modules that modified the default aura frames, as they are no longer accessible to addons.

### Version [4.5.0] - 2026-03-08
#### Added
* Added new module: AuraSkin_BigDefensives.
#### Updated
* Fixed a strata issue where the profile import and export windows appeared below the main options frame.

### Version [4.4.2] - 2026-02-24
#### Added
* Added profile export/import functionality

### Version [4.4.1] - 2026-02-13
#### Added
* AuraSkin_Debuffs: Added an option to color the border based on the auras dispel type.

#### Fixes
* Range: Fixed an issue where the add-on’s alpha setting was being overwritten by the game.
* AurSkin_Buffs & AuraSkin_Debuffs: Added corner textures to avoid visual overlap when the unit frame alpha drops below a certain threshold.
  Border textures now have a texture applied via SetTexture to improve performance when colors change frequently.

### Version [4.4.0] - 2026-02-13
#### Added
* Added new category: Auras.
* Added two new modules: AurSkin_Buffs, AuraSkin_Debuffs.lua
* Added Traditional Chinese (zhTW) translation by @BlueNightSky

### Version [4.3.0] - 2026-02-10
#### Added
* Added new module: Range. Customize the out of range alpha of unit frames.

#### Fixes
* OptionsFactory.lua: Fixed slider widget storing values as strings instead of numbers in the database, which caused errors with strict WoW API functions like SetAlpha.

#### Updated
* Added 120001 as supported Interface version.

### Version [4.2.3] - 2026-02-08
#### Added
* Added a slider to scale the role icon.

### Version [4.2.2] - 2026-02-03
#### Added
* Added a notification message and a check to ensure that the RaidFrameSettingsOptions addon is enabled before attempting to load it.
#### Fixes
* Fixed an issue that cuased the role icon to dissapear on CompactUnitFrame_UpdateRoleIcon.

### Version [4.2.1] - 2026-01-30
#### Added
* Added the option to select for which class the user want to see role icons.

### Version [4.2.0] - 2026-01-27
#### Added
* Added new module: SoloFrame. Displays the party frames even when playing solo.

### Version [4.1.0] - 2026-01-24
#### Added
* Added support for profiles.

#### Updated
* By default, all characters now share the same profile.

#### Fixes
* UnitCache.lua: Prevent unsafe usage of secret values with additional checks.


### Version [4.0.1] - 2026-01-23
#### Fixes
* FrameEnvironment.lua: Fixed an issue where the FRAME_ENV_CREATED event was triggered before the environment table was stored in the frame table. (This fixes the RaidMark module.)
* Added /rfs to the SlashCmdList table.

### Version [4.0.0] - 2026-01-20
* Initial Release of version 4.0.0 for the Midnight pre-patch.
