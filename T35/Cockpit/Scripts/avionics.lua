-- What only DCS knows and the flight model needs for the panel: magnetic heading and the time of day.
-- Everything worked with the mouse is passed on to the flight model as single commands.
dofile(LockOn_Options.script_path .. "command_defs.lua")
dofile(LockOn_Options.script_path .. "beacons.lua")
dofile(LockOn_Options.script_path .. "breakers.lua")
local VERSION = "1.9.10"				-- as in entry.lua; on screen at the start, to see which version DCS has loaded
local dev = GetSelf()
local sensors = get_base_data()

local update_time_step = 0.02
make_default_activity(update_time_step)

local heading = get_param_handle("T35_MAG_HEADING")
local day = get_param_handle("T35_CLOCK_DAY")
local fire, smoke = get_param_handle("T35_FIRE"), false		-- engine fire, 0 to 1, from the flight model
local wire, wire_smoke = get_param_handle("T35_WIRE_FIRE"), false		-- the same for a fire in the wiring
local adf_khz, adf_bearing = get_param_handle("T35_ADF_KHZ"), get_param_handle("T35_ADF_BRG")
local nav_mhz, nav_signal = get_param_handle("T35_NAV_MHZ"), get_param_handle("T35_NAV_SIGNAL")
local nav_bearing, nav_runway = get_param_handle("T35_NAV_BRG"), get_param_handle("T35_NAV_RUNWAY")
local slope_on, slope_off = get_param_handle("T35_GS_ON"), get_param_handle("T35_GS_OFF")		-- glide slope: received, degrees above the aircraft
local dme_nm, dme_kt = get_param_handle("T35_DME_NM"), get_param_handle("T35_DME_KT")		-- DME: distance, speed towards the station
local cover, blocked, tried = get_param_handle("T35_STARTER_COVER"), get_param_handle("T35_STARTER_BLOCKED"), nil		-- starter cover, 1 = open; goes up with every try under the closed cover
local closing, last, last_time = 0, nil, 0			-- distance of the DME station and the clock at the last look, for the speed
local lists, listed = get_param_handle("T35_BEACON_LISTS"), nil	-- goes up when the pilot asks for the list of beacons
local wait = 0
local chocks, crew, crew_wait = get_param_handle("T35_CHOCKS"), nil, 0		-- wheel chocks, 1 = in place; what the ground crew is doing now: "in", "out", "look" or nothing
local seat = get_param_handle("T35_SEAT")		-- where the player sits: 0 front, 1 rear. The cockpit model hides the figure there
local mic = get_param_handle("T35_MIC")			-- INTERCOM switch: 0 HOT, the microphone is always open and the ground crew hears it, 1 COLD
local cold = 1						-- DCS moves a parameter on between two calls of set, so what does not change is set in every update too
mic:set(cold)
local tones = get_param_handle("T35_AUDIO_MKR")		-- button MKR of the audio panel: 1 in = the marker tones are heard (warning_sound.lua)
local tones_in = 1
tones:set(tones_in)
local marker, sense = get_param_handle("T35_MARKER"), get_param_handle("T35_MKR_SW")		-- marker beacon under the aircraft: 1 outer, 2 middle, 3 inner; the switch: 0 HIGH
marker:set(0)
local held_shut, asked = get_param_handle("T35_SEAL_HOLDS"), nil		-- goes up when the canopy cannot move because of its seal
local audio = get_param_handle("T35_AUDIO_POWER")		-- the audio panel of this seat has electricity
local headset = get_param_handle("T35_HEADSET")			-- 1 = the radio is on the headset, for CommRadio/
headset:set(0)
local greet = 5						-- seconds after the start in which the hint about the chocks may come
local CREW_TIME = 4					-- seconds
adf_bearing:set(-1)
local adf_start = get_param_handle("T35_ADF_START")		-- kHz of the nearest beacon at the start; the flight model sets the ADF to it once
adf_start:set(0)
get_param_handle("T35_ZERO"):set(0)			-- for the gauge Detent, see clickabledata.lua
local started = false
nav_signal:set(0)
slope_on:set(0)
dme_nm:set(-1)
heading:set(-1)						-- until the first reading arrives

-- Wheel chocks. The menu Ground Crew > Wheel chocks (comm.lua) and the key ask here. DCS's own ground crew sends the two events.
dev:listen_event("WheelChocksOn")
dev:listen_event("WheelChocksOff")
dev:listen_command(Keys.ChocksPlace)
dev:listen_command(Keys.MicSelect)
dev:listen_command(Keys.ChocksRemove)
dev:listen_command(Keys.ChocksToggle)

local function placed() return (chocks:get() or 0) > 0.5 end

local function crew_does(job)
	dispatch_action(nil, job == "in" and Keys.ChocksIn or Keys.ChocksOut)
	crew, crew_wait = job == "in" and "look_in" or "look_out", 0.5		-- and then see whether it is done
end

local function ask_crew(job)
	if placed() == (job == "in") and not crew then
		print_message_to_user(job == "in" and "Ground crew: the wheel chocks are already in place." or "Ground crew: there are no wheel chocks.", 6)
		return
	end
	crew, crew_wait = job, CREW_TIME
end

function CockpitEvent(event, _value)
	if event == "WheelChocksOn" and not placed() then crew_does("in")
	elseif event == "WheelChocksOff" and placed() then crew_does("out") end
end

local function ground_crew()
	if greet > 0 then
		greet = greet - update_time_step
		if placed() then greet = 0; print_message_to_user("The wheel chocks are in place. Before taxi: radio menu, Ground Crew, Wheel chocks, Remove, or Right Alt + W.", 15) end
	end
	if not crew then return end
	crew_wait = crew_wait - update_time_step
	if crew_wait > 0 then return end
	if crew == "in" or crew == "out" then crew_does(crew); return end
	if placed() ~= (crew == "look_in") then
		print_message_to_user("Ground crew: we cannot place the chocks. Stand still on the ground first.", 8)
	else
		print_message_to_user(crew == "look_in" and "Ground crew: wheel chocks in place." or "Ground crew: wheel chocks removed.", 6)
	end
	crew = nil
end

function post_initialize()
	print_message_to_user("T-35 Pillán, version " .. VERSION, 10)
end

function update()
	seat:set(get_player_crew_index and get_player_crew_index() or 0)
	ground_crew()
	mic:set(cold)
	tones:set(tones_in)
	headset:set((audio:get() or 0) > 0.5 and 1 or 0)
	heading:set(math.deg(sensors.getMagneticHeading()) % 360)
	day:set(get_absolute_model_time() % 86400)			-- seconds since midnight
	-- From the frequencies in the receivers to the stations, five times a second
	wait = wait - update_time_step
	if wait <= 0 then
		wait = 0.2
		local x, y, z = sensors.getSelfCoordinates()
		if not started then started = true; adf_start:set(adf_nearest(x, z)) end
		adf_bearing:set(adf_station(adf_khz:get() or 0, x, z))
		marker:set(marker_below(x, y, z, (sense:get() or 1) == 0))
		local signal, bearing, runway, off_path, range = nav_station(nav_mhz:get() or 0, x, y, z)
		nav_signal:set(signal)
		nav_bearing:set(bearing)
		nav_runway:set(runway)
		slope_on:set(off_path and 1 or 0)
		slope_off:set(off_path or 0)
		dme_nm:set(range and range / 1852 or -1)
		local now = get_absolute_model_time()
		-- The speed over a whole second: if DCS moves the position on less often than this script looks, single steps are 0 or far too long
		if not (range and last) or now < last_time then
			closing, last, last_time = 0, range, now
		elseif now - last_time >= 1 then
			closing = (last - range) / (now - last_time)
			if math.abs(closing) > 400 then closing = 0 end						-- a jump is another station, not speed
			last, last_time = range, now
		end
		dme_kt:set(closing * 1.94384)
		local n = lists:get() or 0
		if listed and n > listed then print_message_to_user(beacon_list(x, y, z), 20) end
		listed = n
	end
	local n = blocked:get() or 0
	if tried and n > tried then print_message_to_user("Open the red cover of the starter first: a click on it, or Right Alt + Home.", 8) end
	tried = n
	n = held_shut:get() or 0
	if asked and n > asked then print_message_to_user("The canopy seal is full of air. Hold CANOPY SEAL on DUMP for five seconds, then OFF.", 8) end
	asked = n
	-- A pilot smells an engine fire. Nothing in the cockpit shows it at first, so the screen says it.
	local f = fire:get() or 0
	if not smoke and f > 0.2 then
		smoke = true
		print_message_to_user("Smoke in the cockpit. It smells of burning fuel and oil.", 10)
	elseif smoke and f <= 0 then
		smoke = false
		print_message_to_user("The smoke is clearing.", 10)
	end
	local w = wire:get() or 0
	if not wire_smoke and w > 0.1 then
		wire_smoke = true
		print_message_to_user("Smoke in the cockpit. It smells of burning insulation, an electrical fire.", 10)
	elseif wire_smoke and w <= 0 then
		wire_smoke = false
		print_message_to_user("The smell of burning insulation is going away.", 10)
	end
end

local D, K = device_commands, Keys
-- up or clockwise, down or anticlockwise, and how many commands for one click of the mouse wheel.
-- The last number, for trims: how far one click moves them, in thousandths of the full trim
local TURN = {
	[D.Baro]       = { K.BaroUp, K.BaroDown, 1 },
	[D.Course]     = { K.CourseRight, K.CourseLeft, 2 },
	[D.HdgBug]     = { K.HdgBugRight, K.HdgBugLeft, 2 },
	[D.Card]       = { K.CardRight, K.CardLeft, 2 },
	[D.DmeMode]    = { K.DmeModeNext, K.DmeModePrevious, 1 },
	[D.EgtMark]    = { K.EgtMarkUp, K.EgtMarkDown, 1 },
	[D.Seal]       = { K.SealNext, K.SealPrevious, 1 },
	[D.PumpRear]   = { K.RearPumpNext, K.RearPumpPrevious, 1 },
	[D.NavMhz]     = { K.NavMhzUp, K.NavMhzDown, 1 },
	[D.NavKhz]     = { K.NavKhzUp, K.NavKhzDown, 1 },
	[D.Adf100]     = { K.Adf100Up, K.Adf100Down, 1 },
	[D.Adf10]      = { K.Adf10Up, K.Adf10Down, 1 },
	[D.Adf1]       = { K.Adf1Up, K.Adf1Down, 1 },
	[D.Throttle]   = { K.ThrottleUp, K.ThrottleDown, 5 },
	[D.Rpm]        = { K.RpmUp, K.RpmDown, 4 },
	[D.Mixture]    = { K.MixtureUp, K.MixtureDown, 4 },
	[D.Trim]       = { K.TrimDown, K.TrimUp, 1, 8 },
	[D.RudderTrim] = { K.TrimYawRight, K.TrimYawLeft, 1, 12 },
	[D.Flap]       = { K.FlapsUp, K.FlapsDown, 1 },
	[D.Magneto]    = { K.MagnetoNext, K.MagnetoPrevious, 1 },
	[D.DimPanel]   = { K.PanelLightUp, K.PanelLightDown, 10 },
	[D.DimRadio]   = { K.RadioLightUp, K.RadioLightDown, 10 },
	[D.DimConsole] = { K.ConsoleLightUp, K.ConsoleLightDown, 10 },
	[D.DimMap]     = { K.MapLightUp, K.MapLightDown, 10 },
	[D.Xpdr1000]   = { K.Xpdr1000Up, K.Xpdr1000Down, 1 },
	[D.Xpdr100]    = { K.Xpdr100Up, K.Xpdr100Down, 1 },
	[D.Xpdr10]     = { K.Xpdr10Up, K.Xpdr10Down, 1 },
	[D.Xpdr1]      = { K.Xpdr1Up, K.Xpdr1Down, 1 },
	[D.XpdrMode]   = { K.XpdrModeNext, K.XpdrModePrevious, 1 },
	[D.Selector]   = { K.SelectorNext, K.SelectorPrevious, 1 },
}
local CLICK = {
	[D.Gear] = K.Gear, [D.Canopy] = K.Canopy, [D.Parking] = K.ParkingBrake, [D.Master] = K.Master, [D.Pump] = K.FuelPump,
	[D.Landing] = K.LandingLight, [D.Nav] = K.NavLights, [D.Strobe] = K.Strobes, [D.GReset] = K.GReset, [D.Pitot] = K.PitotHeat, [D.AlternateAir] = K.AlternateAir,
	[D.NavPower] = K.NavPower, [D.NavRadial] = K.NavRadial, [D.NavTransfer] = K.NavTransfer,
	[D.AdfPower] = K.AdfPower, [D.AdfAntenna] = K.AdfAntenna, [D.AdfBfo] = K.AdfBfo, [D.AdfSwap] = K.AdfSwap, [D.AdfTimer] = K.AdfTimer, [D.AdfReset] = K.AdfReset,
	[D.Rmi1] = K.RmiSingle, [D.Rmi2] = K.RmiDouble, [D.Slave] = K.Slave, [D.MarkerSense] = K.MarkerSense, [D.HornSilence] = K.HornSilence, [D.Alternator] = K.Alternator,
	[D.ClockSelect] = K.ClockSelect, [D.ClockRun] = K.ClockRun, [D.ClockReset] = K.ClockReset,
	[D.MapFilter] = K.MapFilter, [D.NavBright] = K.NavBright,
	[D.StarterCover] = K.StarterCover, [D.XpdrIdent] = K.XpdrIdent, [D.Mic] = K.MicSelect,
}

local HELD = {
	[D.LampTest] = { K.LampTestOn, K.LampTestOff }, [D.EmergencyGear] = { K.EmergencyGearOn, K.EmergencyGearOff }, [D.Volts] = { K.VoltsOn, K.VoltsOff },
	[D.GearTest] = { K.GearLampTestOn, K.GearLampTestOff }, [D.MarkerTest] = { K.MarkerTestOn, K.MarkerTestOff },
}

function SetCommand(command, value)
	if command == K.MicSelect then
		cold = 1 - cold
		mic:set(cold)
		print_message_to_user(cold == 1 and "INTERCOM switch: COLD, only the push-to-talk key is heard." or "INTERCOM switch: HOT, the ground crew hears you.", 5)
	elseif command == K.CrewDeaf then
		print_message_to_user((audio:get() or 0) < 0.5 and "The ground crew does not hear you: the audio panel has no electricity. Check the master switch and the AUDIO breaker, or open the canopy."
			or "The ground crew does not hear you. Set the INTERCOM switch to HOT (Right Ctrl + \\), or open the canopy.", 10)
	elseif command == K.ChocksPlace then ask_crew("in")
	elseif command == K.ChocksRemove then ask_crew("out")
	elseif command == K.ChocksToggle then
		local now = placed()
		if crew == "in" then now = true elseif crew == "out" then now = false end
		ask_crew(now and "out" or "in")
	elseif command == D.Starter then
		-- Closed, the cover is all there is to click on, so the click opens it. The next one holds the switch.
		local on = (cover:get() or 0) > 0.5 and K.StarterOn or K.StarterCover
		dispatch_action(nil, value > 0 and on or K.StarterOff)
	elseif HELD[command] then
		dispatch_action(nil, value > 0 and HELD[command][1] or HELD[command][2])
	elseif value == 0 then
		return
	elseif command == D.AudioMkr then
		tones_in = 1 - tones_in
		tones:set(tones_in)
	elseif command == D.Mixture and value < 0 and seat:get() == 1 then
		print_message_to_user("The rear mixture lever only goes forward. The catch that lets it back is on the front lever.", 6)
	elseif TURN[command] then
		local t = TURN[command]
		for _i = 1, t[3] do dispatch_action(nil, value > 0 and t[1] or t[2], t[4]) end
	elseif CLICK[command] then
		dispatch_action(nil, CLICK[command])
	elseif breaker_command(command) then
		dispatch_action(nil, breaker_command(command))
	end
end

need_to_be_closed = false
