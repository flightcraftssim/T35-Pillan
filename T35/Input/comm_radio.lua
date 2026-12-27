-- Keys of the COMM radio package. In keyboard/default.lua and joystick/default.lua of the aircraft:
--     dofile(folder .. "../comm_radio.lua")
--     comm_radio_bindings(res, true)			-- false for the joystick: commands without default keys
-- A third argument changes keys, for example { Towers = { "T", "RCtrl" } }.
-- The numbers match Cockpit/Scripts/CommRadio/numbers.lua.
function comm_radio_bindings(res, with_keys, keys)
	keys = keys or {}
	-- DCS's own commands for the radio menu. The common key file of DCS may not have them.
	local rows = {
		{ 'Menu',     'Communication menu',  { '\\' }, iCommandToggleCommandMenu },
		{ 'Dialog',   'Switch dialog',       { '\\', 'LShift' }, ICommandSwitchDialog },
		{ 'MainMenu', 'Switch to main menu', { '\\', 'LCtrl' }, ICommandSwitchToCommonDialog },
		{ 'Ptt',      'COMM radio: push to talk', { '\\', 'RAlt' }, 10900, 10901 },
		{ 'MhzUp',    'COMM frequency up, 1 MHz',     { '=', 'LCtrl' }, 10902 },
		{ 'MhzDown',  'COMM frequency down, 1 MHz',   { '-', 'LCtrl' }, 10903 },
		{ 'KhzUp',    'COMM frequency up, 25 kHz',    { '=', 'LShift' }, 10904 },
		{ 'KhzDown',  'COMM frequency down, 25 kHz',  { '-', 'LShift' }, 10905 },
		{ 'Power',    'COMM radio on/off', nil, 10906 },
		{ 'Towers',   'Show the towers and their frequencies', { 'N', 'RShift' }, 10907 },
		{ 'Swap',     'COMM radio: standby frequency to use (radios with two windows)', nil, 10908 },
	}
	local there = {}
	for _i, c in ipairs(res.keyCommands) do if c.down then there[c.down] = true end end
	for _i, r in ipairs(rows) do
		if r[4] and not there[r[4]] then
			local b = { name = _(r[2]), category = _('Communications'), down = r[4], up = r[5] }
			local k = keys[r[1]] or r[3]
			if with_keys and k then b.combos = { { key = k[1], reformers = k[2] and { k[2] } or nil } } end
			res.keyCommands[#res.keyCommands + 1] = b
		end
	end
end
