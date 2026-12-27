-- The engine as heard outside, for every T-35 near the camera. DCS's own engine sound is silenced: sound_name in
-- Database/T35.lua. Cockpit/Scripts/engine_sound.lua does the same in the cockpit; keep the two alike.
-- Here DCS only tells the engine speed and whether it runs, so the speed shows what the starter does.
dofile("Tools.lua")						-- from DCS: updateHost

local host = ED_AudioAPI.createHost(ED_AudioAPI.ContextWorld, "T35_ENGINE")
local sounds = {}
for _i, name in ipairs({ "StarterBegin", "StarterLoop", "StarterEnd", "Catch", "RunDown", "Propeller",
	"Run600", "Run1000", "Run1500", "Run2100", "Run2700" }) do
	sounds[name] = ED_AudioAPI.createSource(host, "T35/" .. name .. "Out")
end

local LOOP_AT = 0.6						-- seconds into StarterBegin
local TOP = 200							-- rpm; the starter alone reaches about 150
local low, high							-- slowest speed since the last start, fastest speed during this one
local cranking, looping, since = false, false, 0
local SPEEDS = { 600, 1000, 1500, 2100, 2700 }		-- rpm of the loops
local level = {}
local caught, on, load, last, before = nil, nil, 0, 0, nil		-- as in engine_sound.lua; before: the time of the last update
local ran = false

local function stop(...)
	for _i, name in ipairs({ ... }) do ED_AudioAPI.stopSource(sounds[name]) end
end

-- A loop runs only while it can be heard.
local function loop(name, gain, pitch)
	local s = sounds[name]
	if gain < 0.003 then
		if level[name] then ED_AudioAPI.stopSource(s) end
		level[name] = nil
		return
	end
	ED_AudioAPI.setSourceGain(s, gain)
	ED_AudioAPI.setSourcePitch(s, pitch)
	if not level[name] then ED_AudioAPI.playSourceLooped(s) end
	level[name] = gain
end

-- The two loops nearest to the engine speed, bent to it, and the propeller.
local function engine(n, power, runs, dt)
	local target = runs and 1 or 0
	on = on or target
	if caught then caught = caught + dt end
	if runs and caught and caught < 4.5 then
		on = math.sin(math.max(0, math.min(1, (caught - 2.0) / 2.5)) * math.pi / 2)		-- while Catch fades out
	else
		on = on + math.max(-dt / 0.25, math.min(dt / 0.25, target - on))
	end
	local want = runs and math.max(0, math.min(1, power / math.max(n / 2700, 0.1))) or 0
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
	if not runs and n < 650 and (last >= 650 or ran) then ED_AudioAPI.playSourceOnce(sounds.RunDown)
	elseif runs and not ran then ED_AudioAPI.stopSource(sounds.RunDown) end
	last, ran = n, runs
end

function onInit(params) end
function onEvent_cockpitCreate() end
function onEvent_cockpitDestroy() end

function onUpdate(params)
	updateHost(host, params)
	local rpm, runs = (params.coreRPM_1 or 0) * 2700, (params.flame_1 or 0) > 0.5
	low = math.min(low or rpm, rpm)
	if cranking then
		high = math.max(high, rpm)
		if runs or rpm > TOP then
			cranking = false
			stop("StarterBegin", "StarterLoop")
			ED_AudioAPI.playSourceOnce(sounds.Catch)
			caught = 0
		elseif rpm < high - 20 then			-- the starter was let go
			cranking, low = false, rpm
			stop("StarterBegin", "StarterLoop")
			ED_AudioAPI.playSourceOnce(sounds.StarterEnd)
		elseif not looping and params.timestamp - since >= LOOP_AT then
			looping = true
			ED_AudioAPI.playSourceLooped(sounds.StarterLoop)
		end
	elseif rpm > low + 12 and rpm < TOP and not runs then
		cranking, looping, high, since = true, false, rpm, params.timestamp
		stop("StarterEnd", "Catch", "RunDown")
		ED_AudioAPI.playSourceOnce(sounds.StarterBegin)
	elseif not runs and rpm < 5 then
		stop("Catch")						-- it died again
	end
	if ran and not runs then caught = nil end
	local dt = math.max(0, math.min(0.2, params.timestamp - (before or params.timestamp)))
	before = params.timestamp
	engine(rpm, params.turbPower_1 or params.thrust_1 or 0, runs, dt)
	if runs then low = rpm end
end
