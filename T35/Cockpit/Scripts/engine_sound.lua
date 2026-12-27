-- The engine as heard in the cockpit: starter, coughs, catch, running, stopping. DCS's own engine sound is silenced
-- (sound_name in Database/T35.lua and Sounds/sdef/Aircrafts/Engines/T35).
-- T35-flyable/source/build_sounds.py makes the files. Sounds/Sounders/Aircraft/Planes/T35.lua does the same outside.
local dev = GetSelf()
local update_time_step = 0.05
make_default_activity(update_time_step)

-- from the flight model
local cranking = get_param_handle("T35_CRANKING")	-- 1: the starter turns the engine and it does not run yet
local prime    = get_param_handle("T35_PRIME")		-- 0 to 1: how close the first cylinder is to firing. Stays at 0 without fuel or spark
local running  = get_param_handle("T35_RUNNING")
local rpm      = get_param_handle("T35_RPM")		-- percent of 2,700
local power    = get_param_handle("T35_POWER")		-- percent

local LOOP_AT = 0.6						-- seconds into StarterBegin
local COUGH = { 0.45, 0.80 }			-- how primed the engine is at each cough
local SPEEDS = { 600, 1000, 1500, 2100, 2700 }		-- rpm of the loops
local sounds, level = {}, {}
local was_cranking, was_running, time, coughs, looping = nil, nil, 0, 0, false
local caught, on, load, last = nil, 0, 0, 0		-- seconds since the catch; how far the running sound is in; how hard the engine works; rpm before

function post_initialize()
	local host = create_sound_host("T35_ENGINE", "3D", 1.8, -0.4, 0)		-- in front of the panel
	for _i, name in ipairs({ "StarterBegin", "StarterLoop", "StarterEnd", "Cough1", "Cough2", "Catch", "RunDown", "Propeller",
		"Run600", "Run1000", "Run1500", "Run2100", "Run2700" }) do
		sounds[name] = host:create_sound("T35/" .. name .. "In")
	end
end

local function stop(...)
	for _i, name in ipairs({ ... }) do sounds[name]:stop() end
end

-- A loop runs only while it can be heard.
local function loop(name, gain, pitch)
	local s = sounds[name]
	if gain < 0.003 then
		if level[name] then s:stop() end
		level[name] = nil
		return
	end
	if not level[name] then s:play_continue() end
	level[name] = gain
	s:update(pitch, gain, nil)
end

-- The two loops nearest to the engine speed, bent to it, and the propeller.
local function engine(n, runs, dt)
	local target = runs and 1 or 0
	if caught then caught = caught + dt end
	if runs and caught and caught < 4.5 then
		on = math.sin(math.max(0, math.min(1, (caught - 2.0) / 2.5)) * math.pi / 2)		-- while Catch fades out
	else
		on = on + math.max(-dt / 0.25, math.min(dt / 0.25, target - on))
	end
	local want = runs and math.max(0, math.min(1, (power:get() or 0) / math.max(n / 27, 10))) or 0
	load = load + (want - load) * math.min(1, dt / 0.12)
	for i, base in ipairs(SPEEDS) do
		local below, above = SPEEDS[i - 1], SPEEDS[i + 1]
		local far = 0
		if n < base and below then far = (base - n) / (base - below)
		elseif n > base and above then far = (n - base) / (above - base) end
		local near = far < 1 and math.cos(far * math.pi / 2) or 0
		loop("Run" .. base, near * on * (0.45 + 0.55 * load), n / base)
	end
	loop("Propeller", (n / 2700) ^ 3 * (0.5 + 0.5 * load), n / 2700)
	if not runs and n < 650 and (last >= 650 or was_running) then sounds.RunDown:play_once()
	elseif runs and not was_running then sounds.RunDown:stop() end
	last = n
end

function update()
	local c, r = (cranking:get() or 0) > 0.5, (running:get() or 0) > 0.5
	if was_running == nil then was_running, was_cranking = r, false end		-- a hot start has no catch
	if c and not was_cranking then
		time, coughs, looping = 0, 0, false
		stop("StarterEnd", "Catch", "RunDown")
		sounds.StarterBegin:play_once()
	elseif c then
		time = time + update_time_step
		if not looping and time >= LOOP_AT then
			looping = true
			sounds.StarterLoop:play_continue()
		end
		local p = prime:get() or 0
		if COUGH[coughs + 1] and p > COUGH[coughs + 1] and p < 1 and time > 0.3 then
			coughs = coughs + 1
			sounds["Cough" .. coughs]:play_once()
		end
	elseif was_cranking then
		stop("StarterBegin", "StarterLoop")
		if not r then sounds.StarterEnd:play_once() end
	end
	if r and not was_running and (rpm:get() or 0) < 20 then
		sounds.Catch:play_once()
		caught = 0
	elseif was_running and not r then
		stop("Catch")
		caught = nil
	end
	engine((rpm:get() or 0) * 27, r, update_time_step)
	was_cranking, was_running = c, r
end

need_to_be_closed = false
