dofile(LockOn_Options.script_path .. "devices.lua")
dofile(LockOn_Options.common_script_path .. "tools.lua")

MainPanel = { "ccMainPanel", LockOn_Options.script_path .. "mainpanel_init.lua", {} }

creators = {}
creators[devices.AVIONICS] = { "avLuaDevice", LockOn_Options.script_path .. "avionics.lua" }
creators[devices.ENGINE_SOUND] = { "avLuaDevice", LockOn_Options.script_path .. "engine_sound.lua" }
creators[devices.WARNING_SOUND] = { "avLuaDevice", LockOn_Options.script_path .. "warning_sound.lua" }
dofile(LockOn_Options.script_path .. "CommRadio/device_init.lua")

indicators = {}

dofile(LockOn_Options.common_script_path .. "KNEEBOARD/declare_kneeboard_device.lua")
