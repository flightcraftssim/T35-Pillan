-- Circuit breakers of the T-35B flight manual (O.T. 1T-35B-1, figure 1-7): the one list for clickabledata.lua, avionics.lua,
-- Input/commands.lua and Database/T35.lua. Same order as enum Breaker in T35-flyable/flight-model/src/breakers.h.
-- Number i has command 10100 + i and mouse command 3200 + i. build_cockpit.py makes the points PNT_CB_<name> and the arguments 210 + i.
BREAKERS = {
	{ "ALT", "ALT, 70 A: alternator" }, { "ALT_FIELD", "ALT FIELD, 5 A" },
	{ "STARTER", "STARTER, 5 A" }, { "BOOSTER", "BOOSTER, 5 A: electric fuel pump" }, { "ENG_INST", "ENG INST, 5 A: engine instruments" },
	{ "LDG_LTS", "LDG LTS, 5 A: landing light switch" }, { "GEAR_CONTROL", "LDG GEAR, 5 A: lever, lights and horn" },
	{ "STAB_TRIM", "STABILIZER TRIM, 2 A" }, { "AILERON_TRIM", "AILERON TRIM, 2 A" }, { "RUDDER_TRIM", "RUDDER TRIM, 2 A" },
	{ "PITOT_HEAT", "PITOT HTR, 10 A" }, { "FLAP_POS", "FLAP POS, 5 A" }, { "CANOPY_SEAL", "CANOPY SEAL, 2 A" },
	{ "FLAPS", "FLAPS, 7 A: motor" }, { "GEAR_PUMP", "LDG GEAR, 25 A: pump" }, { "TRIM_CONTROL", "TRIM CONTROL SERVO/TAB, 1 A" },
	{ "STALL_HORN", "STALL HORN, 5 A" }, { "TURN_SLIP", "TURN SLIP, 3 A" },
	{ "ESSENTIAL_BUS", "ESSENTIAL BUS, 10 A" }, { "FRONT_PANEL_LIGHTS", "FWD INST PANEL LTS, 5 A" },
	{ "DME", "DME, 3 A" }, { "TRANSPONDER", "TDR, 3 A: transponder" }, { "ADF", "ADF, 1 A" }, { "MARKER", "MKR, 1 A" },
	{ "VHF1", "VHF 1, 10 A" }, { "AUDIO1", "AUDIO 1, 1 A" }, { "RMI1", "RMI 1, 1 A" }, { "GYRO1", "GIRO 1, 2 A" }, { "ALT_DIG", "ALT DIG, 1 A" },
	{ "FRONT_WARNINGS", "FWD WNG PANEL, 5 A: warning lights" }, { "LANDING_LAMP", "LGS, 10 A: landing light lamp" }, { "CONSOLE_LIGHTS", "CONSOLE, 5 A: lights" },
	{ "RADIO_LIGHTS", "RADIO, 5 A: lights" },
	{ "MAP_LIGHT", "MAP, 2 A" }, { "STROBES", "STROBE, 10 A" }, { "NAV_LIGHTS", "NAV, 5 A: navigation lights" },
	{ "REAR_WARNINGS", "AFT WNG PANEL, 5 A: warning lights", rear = true }, { "REAR_PANEL_LIGHTS", "AFT INST PANEL, 5 A: lights", rear = true },
	{ "REAR_RADIO_LIGHTS", "RADIO, 5 A: lights", rear = true },
	{ "AUDIO2", "AUDIO 2, 1 A", rear = true }, { "VHF2", "VHF 2, 10 A", rear = true }, { "RMI2", "RMI 2, 1 A", rear = true },
	{ "GYRO2", "GYRO 2, 2 A", rear = true },
}
-- Faults that stay, for the emergency procedures of the manual: the breaker pops again when it is pushed in.
local SHORTS = { ALT = true, GEAR_PUMP = true, FLAPS = true, STAB_TRIM = true }
local COMMAND, MOUSE = 10100, 3200

-- clickabledata.lua, behind the loop for the rear cockpit: every breaker belongs to one seat
function breaker_points(elements, switch)
	for i, b in ipairs(BREAKERS) do
		local e = switch(_("Circuit breaker ") .. b[2], MOUSE + i)
		e.crew_member_access = { b.rear and 1 or 0 }
		elements["PNT_CB_" .. b[1]] = e
	end
end

-- avionics.lua: from the click to the command of the flight model
function breaker_command(mouse)
	return BREAKERS[mouse - MOUSE] and COMMAND + mouse - MOUSE
end

-- Input/commands.lua: no default keys
function breaker_keys(keys)
	for i, b in ipairs(BREAKERS) do
		keys[#keys + 1] = { "Circuit breaker " .. (b.rear and "rear " or "") .. b[2], "Circuit breakers", nil, COMMAND + i }
	end
end

-- Database/T35.lua: "cb_<name>" pops once, "cb_<name>_short" every time
function breaker_failures(failures)
	local function add(id, label)
		failures[#failures + 1] = { id = id, label = _(label), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 }
	end
	for _i, b in ipairs(BREAKERS) do
		local label = "BREAKER: " .. (b.rear and "rear " or "") .. b[2]
		add("cb_" .. b[1]:lower(), label .. ", pops once")
		if SHORTS[b[1]] then add("cb_" .. b[1]:lower() .. "_short", label .. ", pops every time") end
	end
end
