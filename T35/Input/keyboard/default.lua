dofile(folder .. "../../Cockpit/Scripts/breakers.lua")		-- before commands.lua, which uses it. Only this file knows "folder"
dofile(folder .. "../commands.lua")
local res = external_profile("Config/Input/Aircrafts/common_keyboard_binding.lua")
join(res.keyCommands, t35_bindings(true))
dofile(folder .. "../comm_radio.lua")
comm_radio_bindings(res, true)
return res
