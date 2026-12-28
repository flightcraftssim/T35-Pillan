-- Switches, levers and knobs that work with the mouse. The names are connectors in the cockpit model.
-- The arg numbers below belong to no moving part: the flight model moves the parts, through mainpanel_init.lua.
dofile(LockOn_Options.script_path .. "command_defs.lua")
dofile(LockOn_Options.script_path .. "devices.lua")
dofile(LockOn_Options.script_path .. "breakers.lua")

local gettext = require("i_18n")
_ = gettext.translate

cursor_mode = { CUMODE_CLICKABLE = 0, CUMODE_CLICKABLE_AND_CAMERA = 1, CUMODE_CAMERA = 2 }
clickable_mode_initial_status = cursor_mode.CUMODE_CLICKABLE
use_pointer_name = true

local next_arg = 900
local function free_arg() next_arg = next_arg + 1; return next_arg end

-- turned with the mouse wheel
local function knob(hint, command)
	return {
		class     = { class_type.LEV },
		hint      = hint,
		device    = devices.AVIONICS,
		action    = { command },
		arg       = { free_arg() },
		arg_value = { 1 },
		arg_lim   = { { 0, 1 } },
		updatable = { false },
		use_OBB   = true,				-- only inside the box of the point
		gain      = { 0.1 },
		relative  = { true },
	}
end

-- A radio knob with clicks, as the frequency knobs of the community A-4E-C: one step for each click of the mouse (left back, right on) or of
-- the wheel. A lever as above sends a step for every little movement of the mouse while the button is down.
-- DCS adds arg_value to where the argument stands, so the gauge Detent in mainpanel_init.lua holds the one they share at 0.
local DETENT = 305
local function detent(hint, command)
	return {
		class     = { class_type.TUMB, class_type.TUMB },
		hint      = hint,
		device    = devices.AVIONICS,
		action    = { command, command },
		arg       = { DETENT, DETENT },
		arg_value = { -1, 1 },
		arg_lim   = { { -1, 1 }, { -1, 1 } },
		updatable = false,
		cycle     = false,
		use_OBB   = true,
	}
end

-- every click changes the position
local function switch(hint, command)
	return {
		class     = { class_type.BTN },
		hint      = hint,
		device    = devices.AVIONICS,
		action    = { command },
		arg       = { free_arg() },
		arg_value = { 1 },
		arg_lim   = { { 0, 1 } },
		use_release_message = { false },
		use_OBB   = true,
	}
end

elements = {}
elements["PNT_BARO"]        = knob(_("Altimeter setting"), device_commands.Baro)
elements["PNT_CRS"]         = knob(_("HSI course"), device_commands.Course)
elements["PNT_HDG_BUG"]     = knob(_("HSI heading mark"), device_commands.HdgBug)
elements["PNT_CARD"]        = knob(_("Slave meter: turns the compass card, with the other switch on FREE"), device_commands.Card)
elements["PNT_EGT_MARK"]    = knob(_("EGT: red hand"), device_commands.EgtMark)
elements["PNT_NAV_MHZ"]     = detent(_("NAV frequency, 1 MHz, in the standby window"), device_commands.NavMhz)
elements["PNT_ADF_100"]     = detent(_("ADF frequency, 100 kHz"), device_commands.Adf100)
elements["PNT_ADF_10"]      = detent(_("ADF frequency, 10 kHz"), device_commands.Adf10)
elements["PNT_ADF_1"]       = detent(_("ADF frequency, 1 kHz"), device_commands.Adf1)
elements["PNT_DME_MODE"]    = knob(_("DME: off, NAV 1, hold, NAV 2"), device_commands.DmeMode)
elements["PNT_SEAL"]        = knob(_("Canopy seal: dump, off, on"), device_commands.Seal)
elements["PNT_XPDR_1000"]   = detent(_("Transponder code, first figure"), device_commands.Xpdr1000)
elements["PNT_XPDR_100"]    = detent(_("Transponder code, second figure"), device_commands.Xpdr100)
elements["PNT_XPDR_10"]     = detent(_("Transponder code, third figure"), device_commands.Xpdr10)
elements["PNT_XPDR_1"]      = detent(_("Transponder code, fourth figure"), device_commands.Xpdr1)
elements["PNT_XPDR_MODE"]   = knob(_("Transponder: off, standby, on, altitude, test"), device_commands.XpdrMode)
elements["PNT_THROTTLE"]    = knob(_("Throttle"), device_commands.Throttle)
elements["PNT_RPM"]         = knob(_("Propeller rpm"), device_commands.Rpm)
elements["PNT_MIXTURE"]     = knob(_("Mixture"), device_commands.Mixture)
elements["PNT_TRIM"]        = knob(_("Elevator trim"), device_commands.Trim)
elements["PNT_RUDDER_TRIM"] = knob(_("Rudder trim"), device_commands.RudderTrim)
elements["PNT_FLAP"]        = knob(_("Flaps: up, 17, 34 degrees"), device_commands.Flap)
elements["PNT_MAGNETO"]     = knob(_("Magnetos: off, left, right, both"), device_commands.Magneto)
elements["PNT_DIM_PANEL"]   = knob(_("Dimmer: panel lights"), device_commands.DimPanel)
elements["PNT_DIM_RADIO"]   = knob(_("Dimmer: radio lights"), device_commands.DimRadio)
elements["PNT_DIM_CONSOLE"] = knob(_("Dimmer: console lights"), device_commands.DimConsole)
elements["PNT_MAP_LIGHT"]   = knob(_("Map light"), device_commands.DimMap)
elements["PNT_SELECTOR"]    = knob(_("Fuel selector: left, right, off"), device_commands.Selector)

elements["PNT_GEAR"]    = switch(_("Landing gear"), device_commands.Gear)
elements["PNT_CANOPY"]  = switch(_("Canopy"), device_commands.Canopy)
elements["PNT_PARK"]    = switch(_("Parking brake"), device_commands.Parking)
elements["PNT_AIR"]     = switch(_("Alternate air"), device_commands.AlternateAir)
elements["PNT_MASTER"]  = switch(_("Master switch"), device_commands.Master)
elements["PNT_PUMP"]    = switch(_("Electric fuel pump"), device_commands.Pump)
elements["PNT_LANDING"] = switch(_("Landing light"), device_commands.Landing)
elements["PNT_NAV"]     = switch(_("Navigation lights"), device_commands.Nav)
elements["PNT_PITOT"]   = switch(_("Pitot heat"), device_commands.Pitot)
elements["PNT_STROBE"]  = switch(_("Strobe lights"), device_commands.Strobe)
elements["PNT_BRIGHT"]      = switch(_("Navigation lights: bright, dim"), device_commands.NavBright)
elements["PNT_MAP_FILTER"]  = switch(_("Map light: red filter"), device_commands.MapFilter)
elements["PNT_ADF_POWER"]   = switch(_("ADF on, off"), device_commands.AdfPower)
elements["PNT_ADF_ANT"]     = switch(_("ADF: needle, or antenna only"), device_commands.AdfAntenna)
elements["PNT_ADF_BFO"]     = switch(_("ADF: BFO"), device_commands.AdfBfo)
elements["PNT_ADF_SWAP"]    = switch(_("ADF FRQ: standby frequency to use"), device_commands.AdfSwap)
elements["PNT_ADF_TIMER"]   = switch(_("ADF FLT/ET: flight time, elapsed time"), device_commands.AdfTimer)
elements["PNT_ADF_RESET"]   = switch(_("ADF SET/RST: elapsed time to zero"), device_commands.AdfReset)
elements["PNT_NAV_POWER"]   = switch(_("NAV receiver on, off"), device_commands.NavPower)
elements["PNT_NAV_SWAP"]    = switch(_("NAV: standby frequency to use"), device_commands.NavTransfer)
elements["PNT_RMI_1"]       = switch(_("RMI single needle: ADF in, VOR out"), device_commands.Rmi1)
elements["PNT_RMI_2"]       = switch(_("RMI double needle: ADF in, VOR out"), device_commands.Rmi2)
elements["PNT_SLAVE"]       = switch(_("Slave meter: SLAVE in, FREE out"), device_commands.Slave)
elements["PNT_MARKER_SENSE"] = switch(_("Marker lights: high or low sensitivity"), device_commands.MarkerSense)
elements["PNT_AUDIO_MKR"]   = switch(_("Audio panel: marker tones"), device_commands.AudioMkr)
elements["PNT_HORN"]        = switch(_("Silences the gear horn"), device_commands.HornSilence)
elements["PNT_ALTERNATOR"]  = switch(_("Alternator switch"), device_commands.Alternator)
elements["PNT_MIC"]         = switch(_("Intercom: COLD, or HOT: the ground crew hears you"), device_commands.Mic)
elements["PNT_XPDR_IDENT"]  = switch(_("Transponder IDENT"), device_commands.XpdrIdent)
elements["PNT_CLOCK_SEL"]   = switch(_("Clock: time or timer"), device_commands.ClockSelect)
elements["PNT_CLOCK_RUN"]   = switch(_("Timer start, stop"), device_commands.ClockRun)
elements["PNT_CLOCK_RST"]   = switch(_("Timer to zero"), device_commands.ClockReset)
elements["PNT_G"]       = switch(_("Accelerometer reset"), device_commands.GReset)

-- Gauges and lights: a click does nothing, the pointer shows the name. The training mission puts its boxes round them.
local function gauge(hint) return switch(hint, device_commands.Nothing) end
elements["PNT_GAUGE_RPM"]   = gauge(_("Engine rpm, 100 % is 2,700"))
elements["PNT_GAUGE_MAP"]   = gauge(_("Manifold pressure and fuel flow"))
elements["PNT_GAUGE_EGT"]   = gauge(_("Exhaust gas temperature"))
elements["PNT_GAUGE_FUELP"] = gauge(_("Fuel pressure"))
elements["PNT_GAUGE_OILP"]  = gauge(_("Oil pressure"))
elements["PNT_GAUGE_OILT"]  = gauge(_("Oil temperature"))
elements["PNT_GAUGE_AMP"]   = gauge(_("Ammeter, and voltmeter with its button held"))
elements["PNT_GAUGE_CHT"]   = gauge(_("Cylinder temperature"))
elements["PNT_GAUGE_SUCT"]  = gauge(_("Suction"))
elements["PNT_GAUGE_FUELL"] = gauge(_("Fuel, left tank"))
elements["PNT_GAUGE_FUELR"] = gauge(_("Fuel, right tank"))
elements["PNT_LIGHT_VAC"]        = gauge(_("Light: low suction"))
elements["PNT_LIGHT_FUEL_PRESS"] = gauge(_("Light: low fuel pressure"))
elements["PNT_LIGHT_OIL_PRESS"]  = gauge(_("Light: low oil pressure"))
elements["PNT_LIGHT_ALT"]     = gauge(_("Light: alternator not charging"))
elements["PNT_LIGHT_CANOPY"]  = gauge(_("Light: canopy not closed"))

-- The small NAV knob: the wheel turns it, a click pulls it, and then the right window shows the radial.
elements["PNT_NAV_KHZ"] = {
	class     = { class_type.BTN, class_type.LEV },
	hint      = _("NAV frequency, 0.05 MHz. Click: standby window shows the radial"),
	device    = devices.AVIONICS,
	action    = { device_commands.NavRadial, device_commands.NavKhz },
	arg       = { free_arg(), free_arg() },
	arg_value = { 1, 1 },
	arg_lim   = { { 0, 1 }, { 0, 1 } },
	updatable = { false, false },
	use_release_message = { false, false },
	use_OBB   = true,
	gain      = { 0.1, 0.1 },
	relative  = { false, true },
}

local starter = switch(_("Starter: click the red cover open, then hold the switch"), device_commands.Starter)
starter.stop_action = { device_commands.Starter }
starter.use_release_message = { true }
elements["PNT_STARTER"] = starter
elements["PNT_STARTER_COVER"] = switch(_("Starter cover: close"), device_commands.StarterCover)

local function held(hint, command)
	local e = switch(hint, command)
	e.stop_action = { command }
	e.use_release_message = { true }
	return e
end
elements["PNT_LAMP_TEST"]   = held(_("Warning lights test, hold"), device_commands.LampTest)
elements["PNT_GEAR_HANDLE"] = held(_("Emergency landing gear handle: pull and hold until the three green lights are on"), device_commands.EmergencyGear)
elements["PNT_VOLTS"]       = held(_("Ammeter: hold to read volts"), device_commands.Volts)
elements["PNT_GEAR_TEST"]   = held(_("Test of the red gear light, hold"), device_commands.GearTest)
elements["PNT_MARKER_TEST"] = held(_("Marker lights test, hold"), device_commands.MarkerTest)

dofile(LockOn_Options.script_path .. "CommRadio/clickable.lua")

-- The rear cockpit has the same controls, for the same commands, on points of its own. crew_member_access: 0 = front seat, 1 = rear
-- seat, so nobody works a control through the panel. What only the front one has: T-35B flight manual, figures 1-3, 1-5 and 1-7.
local FRONT_ONLY = {}
for _i, n in ipairs({ "PUMP", "LANDING", "NAV", "STROBE", "BRIGHT", "GEAR_HANDLE", "MASTER", "ALTERNATOR", "STARTER", "STARTER_COVER", "PITOT", "SEAL", "PARK", "MIC",
	"ADF_100", "ADF_10", "ADF_1", "ADF_POWER", "ADF_ANT", "ADF_BFO", "ADF_SWAP", "ADF_TIMER", "ADF_RESET",
	"XPDR_1000", "XPDR_100", "XPDR_10", "XPDR_1", "XPDR_MODE", "XPDR_IDENT" }) do FRONT_ONLY["PNT_" .. n] = true end
next_arg = 1000						-- behind those of the radio (981 to 983) and of the mirror (999)
local rear = {}
for name, e in pairs(elements) do
	if not FRONT_ONLY[name] then
		local copy = {}
		for k, v in pairs(e) do copy[k] = v end
		copy.arg = {}
		for i = 1, #e.arg do copy.arg[i] = e.arg[i] == DETENT and DETENT or free_arg() end
		copy.crew_member_access = { 1 }
		rear[name .. "_REAR"] = copy
	end
	e.crew_member_access = { 0 }
end
for name, e in pairs(rear) do elements[name] = e end
local pump = knob(_("Fuel pump of the rear cockpit: SOLO FLIGHT, OFF, ON"), device_commands.PumpRear)
pump.crew_member_access = { 1 }
elements["PNT_PUMP_REAR"] = pump
breaker_points(elements, switch)
