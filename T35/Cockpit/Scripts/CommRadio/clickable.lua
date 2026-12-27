-- Mouse points of the radio. To be loaded at the end of the aircraft's clickabledata.lua, which has made the tables
-- elements, class_type and devices. S.points names the connectors in the cockpit model; a point that is not named is left out.
dofile(LockOn_Options.script_path .. "CommRadio/numbers.lua")
dofile(LockOn_Options.script_path .. "comm_radio_settings.lua")
local S, M = COMM_RADIO, COMM_RADIO_MOUSE

local function point(connector, class, hint, command, arg, more)
	if not connector then return end
	local e = {
		class = { class }, hint = hint, device = devices.COMM_CONTROL, action = { command }, arg = { arg }, arg_value = { 1 }, arg_lim = { { 0, 1 } },
		use_OBB = true,					-- only inside the box of the point
	}
	for k, v in pairs(more) do e[k] = v end
	elements[connector] = e
end
-- these arguments move nothing in the model
local WHEEL = { updatable = { false }, gain = { 0.1 }, relative = { true } }
point(S.points.mhz,   class_type.LEV, S.name .. _(" frequency, MHz"), M.Mhz, 981, WHEEL)
point(S.points.khz,   class_type.LEV, S.name .. _(" frequency, kHz"), M.Khz, 982, WHEEL)
point(S.points.swap,  class_type.BTN, S.name .. _(": standby frequency to use"), M.Swap, 984, { use_release_message = { false } })
point(S.points.power, class_type.BTN, S.name .. _(" on, off"), M.Power, 983, { use_release_message = { false } })
