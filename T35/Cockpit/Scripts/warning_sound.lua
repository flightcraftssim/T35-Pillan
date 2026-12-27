-- What the pilot hears besides the engine: the horn of the stall warning, the horn of the landing gear, and the marker
-- beacons on the headset. T35-flyable/source/build_tones.py makes the files.
local dev = GetSelf()
local update_time_step = 0.05
make_default_activity(update_time_step)

local stall = get_param_handle("T35_HORN_STALL")		-- from the flight model: 1 = the horn sounds
local gear  = get_param_handle("T35_HORN_GEAR")
local marker = get_param_handle("T35_MKR_HEARD")		-- 0, or 1 outer, 2 middle, 3 inner
local button = get_param_handle("T35_AUDIO_MKR")		-- button MKR of the audio panel
local audio  = get_param_handle("T35_AUDIO_POWER")
local MARKERS = { "MarkerOuter", "MarkerMiddle", "MarkerInner" }
local sounds, on = {}, {}

function post_initialize()
	local horns = create_sound_host("T35_HORNS", "3D", -0.5, 0.2, 0)			-- behind the front seat
	local headset = create_sound_host("T35_HEADSET_TONES", "HEADPHONES", 0, 0, 0)
	sounds.HornStall = horns:create_sound("T35/HornStallIn")
	sounds.HornGear = horns:create_sound("T35/HornGearIn")
	for _i, name in ipairs(MARKERS) do sounds[name] = headset:create_sound("T35/" .. name .. "In") end
end

local function sound(name, wanted)
	if wanted and not on[name] then sounds[name]:play_continue()
	elseif on[name] and not wanted then sounds[name]:stop() end
	on[name] = wanted
end

function update()
	sound("HornStall", (stall:get() or 0) > 0.5)
	sound("HornGear", (gear:get() or 0) > 0.5)
	local heard = (button:get() or 0) > 0.5 and (audio:get() or 0) > 0.5 and marker:get() or 0
	for i, name in ipairs(MARKERS) do sound(name, heard == i) end
end

need_to_be_closed = false
