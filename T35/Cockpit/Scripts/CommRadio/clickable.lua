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
-- A knob with clicks, as the frequency knobs of the community A-4E-C: left button or wheel down one step back, right button or wheel up one
-- step on. DCS adds arg_value to where the argument stands, so the argument has to stay at 0: S.still_arg, held there by a gauge.
-- A lever (class LEV) sends a step for every little movement of the mouse while the button is down, and the figures run away.
local function knob(connector, hint, command, arg)
	point(connector, nil, hint, command, arg, {
		class = { class_type.TUMB, class_type.TUMB }, action = { command, command }, arg = { arg, arg },
		arg_value = { -1, 1 }, arg_lim = { { -1, 1 }, { -1, 1 } }, updatable = false, cycle = false,
	})
end
-- these arguments move nothing in the model
knob(S.points.mhz, S.name .. _(" frequency, MHz"), M.Mhz, S.still_arg or 981)
knob(S.points.khz, S.name .. _(" frequency, kHz"), M.Khz, S.still_arg or 982)
point(S.points.swap,  class_type.BTN, S.name .. _(": standby frequency to use"), M.Swap, 984, { use_release_message = { false } })
point(S.points.power, class_type.BTN, S.name .. _(" on, off"), M.Power, 983, { use_release_message = { false } })
