-- ENAER T-35C Pillan (E.26 Tamiz of the Spanish Air Force) for DCS World. AI and flyable.

-- "t35"   the Pillan's own cockpit
-- "su25t" borrows the cockpit of the free Su-25T. Only to find out whether a problem is in our cockpit.
-- "none"  AI only, as in version 0.6
local COCKPIT = "t35"

local plugin_ID = "T-35 Pillan"
local self_ID   = "T35"					-- the aircraft
declare_plugin(plugin_ID, {
	installed     = true,
	dirName       = current_mod_path,
	displayName   = _("T-35 Pillán"),
	shortName     = "T-35",
	fileMenuName  = _("T-35 Pillán"),
	version       = "1.9.10",
	state         = "installed",
	developerName = "T-35 mod project",
	info          = _("ENAER T-35C Pillán, E.26 Tamiz in the Spanish Air Force. Two-seat primary trainer with its own flight model and cockpit. Test version."),
	encyclopedia_path = current_mod_path .. "/Encyclopedia",
	binaries      = COCKPIT ~= "none" and { "T35_FM" } or nil,
	InputProfiles = COCKPIT ~= "none" and { [self_ID] = current_mod_path .. "/Input" } or nil,
	Missions = { { name = _("T-35 Pillán"), dir = "Missions" } },
	Skins   = { { name = _("T-35 Pillán"), dir = "Theme" } },
	LogBook = COCKPIT ~= "none" and { { name = _("T-35 Pillán"), type = self_ID } } or nil,
})

mount_vfs_model_path   (current_mod_path .. "/Shapes")
mount_vfs_model_path   (current_mod_path .. "/Cockpit/Shapes")
mount_vfs_texture_path (current_mod_path .. "/Textures")
mount_vfs_texture_path (current_mod_path .. "/Cockpit/Textures")
mount_vfs_texture_path (current_mod_path .. "/Theme/ME")
mount_vfs_liveries_path(current_mod_path .. "/Liveries")

dofile(current_mod_path .. "/Database/T35.lua")

if COCKPIT ~= "none" then
	local cfg_path = current_mod_path .. "/FM/config.lua"
	dofile(cfg_path)
	FM[1] = plugin_ID				-- the plugin that owns the DLL, not the aircraft. With the wrong name DCS leaves the player to the AI
	FM[2] = "T35_FM"
	FM.config_path = cfg_path

	local cockpit_scripts = current_mod_path .. "/Cockpit/Scripts/"
	if COCKPIT == "su25t" then
		FM.old = 54
		cockpit_scripts = nil
	end
	make_flyable(self_ID, cockpit_scripts, FM, current_mod_path .. "/comm.lua")

	dofile(current_mod_path .. "/Views.lua")
	make_view_settings(self_ID, ViewSettings, SnapViews)
end

plugin_done()
