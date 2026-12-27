-- The devices of the COMM radio package. To be loaded in the aircraft's device_init.lua, after creators = {}.
-- devices.lua of the aircraft needs numbers for COMM_RADIO, COMM_INTERCOM and COMM_CONTROL.
local path = LockOn_Options.script_path .. "CommRadio/"
creators[devices.COMM_RADIO]    = { "avDefaultLuaRadio", path .. "radio.lua" }		-- DCS's own radio; Lua can switch it on
creators[devices.COMM_INTERCOM] = { "avIntercomWWII",    path .. "intercom.lua", { { "VHF_Radio", devices.COMM_RADIO } } }
creators[devices.COMM_CONTROL]  = { "avLuaDevice",       path .. "control.lua" }
