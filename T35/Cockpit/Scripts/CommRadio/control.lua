-- The front of the radio: knobs, keys, window, power. The settings are in comm_radio_settings.lua of the aircraft.
dofile(LockOn_Options.script_path .. "devices.lua")
dofile(LockOn_Options.script_path .. "CommRadio/numbers.lua")
dofile(LockOn_Options.script_path .. "comm_radio_settings.lua")
dofile(LockOn_Options.script_path .. "CommRadio/towers.lua")
local S, K, M = COMM_RADIO, COMM_RADIO_KEYS, COMM_RADIO_MOUSE
local dev = GetSelf()
local sensors = get_base_data()
local DARK = 10							-- what a figure shows without power

-- DCS moves a parameter on between two calls of set, in the direction of its last change, so a figure that is set only when it changes
-- runs away by itself. show() therefore sets everything in every step, and nothing else does.
local update_time_step = 0.01
make_default_activity(update_time_step)

local supply = S.power and get_param_handle(S.power)
local lit = get_param_handle(S.lit)
local headset = S.headset and get_param_handle(S.headset)		-- selector of the audio panel: 1 = this radio is on the headset
local ptt = get_param_handle("COMMRADIO_PTT")		-- from comm_radio.h: 1 works, below 0 the reason why not
local figures = {}
for i = 1, #S.figures do figures[i] = get_param_handle(S.figures[i]) end

local second = {}						-- a second window for a standby frequency, if the radio has one: then the knobs turn that
for i = 1, #(S.standby or {}) do second[i] = get_param_handle(S.standby[i]) end
local sending = S.transmits and get_param_handle(S.transmits)		-- 1 while the push-to-talk key is held

local turned = {}						-- knobs of the panel that turn: how many notches, 0 to NOTCHES - 1, clockwise
for what, name in pairs(S.turns or {}) do turned[what] = { param = get_param_handle(name), at = 0 } end
local NOTCHES = 18

local pressed = 0						-- the push-to-talk key: 1 while it is held and the radio is on the headset
local khz, standby = S.start_khz, S.standby_khz or S.start_khz
local switched_on, working, connected = true, nil, nil
local quiet = 0							-- seconds until the frequency is read back from the radio
local talk, warned = nil, {}

local function say_once(text)
	if not warned[text] then warned[text] = true; print_message_to_user(text, 15) end
end

local function radio(what, ...)
	local r = GetDevice(devices.COMM_RADIO)
	local args = { ... }
	local ok, answer = pcall(function() return r[what](r, unpack(args)) end)
	if not ok then say_once(S.name .. ": DCS refused " .. what .. ". " .. tostring(answer)) end
	return ok and answer or nil
end

local function show()
	local unit = 100000
	for i = 1, #figures do
		figures[i]:set(working and math.floor(khz / unit) % 10 or DARK)
		if second[i] then second[i]:set(working and math.floor(standby / unit) % 10 or DARK) end
		unit = unit / 10
	end
	lit:set(working and 1 or 0)
	if sending then sending:set(pressed) end
	for _what, t in pairs(turned) do t.param:set(t.at) end
end

local function tune(new)
	khz, quiet = new, 1
	radio("set_frequency", khz * 1E3)
end

local function turn_to(new)				-- what the knobs do
	if S.standby then standby = new else tune(new) end
end

local function swap()
	if S.standby and working then
		local old = khz
		tune(standby)
		standby = old
	end
end

local function knob(what, n)
	if turned[what] then turned[what].at = (turned[what].at + n) % NOTCHES end
end

local function turn_mhz(n)
	knob("mhz", n)
	local khz = S.standby and standby or khz
	local low, high = math.floor(S.min_khz / 1000), math.floor(S.max_khz / 1000)
	local mhz = low + (math.floor(khz / 1000) - low + n) % (high - low + 1)
	turn_to(math.max(S.min_khz, math.min(S.max_khz, mhz * 1000 + khz % 1000)))
end

local function turn_khz(n)
	knob("khz", n)
	local khz = S.standby and standby or khz
	local mhz = math.floor(khz / 1000) * 1000
	turn_to(math.max(S.min_khz, math.min(S.max_khz, mhz + (khz - mhz + n * S.step_khz) % 1000)))
end

local function on_channel(k)			-- the nearest channel, or nil if this radio cannot tune it
	k = math.floor(k / S.step_khz + 0.5) * S.step_khz
	return k >= S.min_khz and k <= S.max_khz and k or nil
end

for _i, c in pairs(K) do if c ~= K.PttOff or S.transmits then dev:listen_command(c) end end

function post_initialize()
	-- the frequency of the aircraft in the Mission Editor
	local ok, f = pcall(function() return tonumber(get_aircraft_mission_data("frequency")) end)
	if ok and f then khz = on_channel(f > 1E6 and f / 1E3 or f * 1E3) or khz end
	show()
end

function update()
	local power = switched_on and (not supply or (supply:get() or 0) > 0.5)
	local on_headset = power and (not headset or (headset:get() or 1) > 0.5)
	if power ~= working or on_headset ~= connected then
		working, connected = power, on_headset
		radio("set_on_off", connected)		-- DCS has no other way to take a radio off the headset. The window stays lit
		tune(khz)
	end
	-- With Easy Communication DCS tunes the radio itself. The window follows it.
	quiet = quiet - update_time_step
	if quiet <= 0 then
		quiet = 0.5
		local f = connected and tonumber(radio("get_frequency"))
		local k = f and on_channel(f / 1E3)
		if k then khz = k end
	end
	if talk then
		talk = talk - update_time_step
		if talk <= 0 then
			talk = nil
			local answer = ptt:get() or 0
			if not working then
				print_message_to_user(S.name .. " is off.", 5)
			elseif not connected then
				print_message_to_user(S.name .. " is not on the headset. Look at the audio panel.", 8)
			elseif answer ~= 1 then
				say_once("Push to talk did not reach the radio (" .. answer .. "). Use the Communication menu key.")
			end
		end
	end
	show()
end

function SetCommand(command, value)
	local n = value > 0 and 1 or -1
	if     command == K.MhzUp   then turn_mhz(1)
	elseif command == K.MhzDown then turn_mhz(-1)
	elseif command == K.KhzUp   then turn_khz(1)
	elseif command == K.KhzDown then turn_khz(-1)
	elseif command == K.PttOn   then talk, pressed = 0.3, connected and 1 or 0
	elseif command == K.PttOff  then pressed = 0
	elseif command == K.Swap or command == M.Swap and value ~= 0 then swap()
	elseif command == K.Towers  then
		local x, _y, z = sensors.getSelfCoordinates()
		print_message_to_user(comm_radio_towers(x, z, on_channel), 20)
	elseif command == K.Power or command == M.Power and value ~= 0 then switched_on = not switched_on
	elseif command == M.Mhz and value ~= 0 then turn_mhz(n)
	elseif command == M.Khz and value ~= 0 then turn_khz(n)
	end
end

need_to_be_closed = false
