-- DCS's radio device. control.lua switches it on and tunes it.
dofile(LockOn_Options.common_script_path .. "Radio.lua")
dofile(LockOn_Options.script_path .. "comm_radio_settings.lua")
local S = COMM_RADIO
local dev = GetSelf()

innerNoise         = getInnerNoise(2.5E-6, 10.0)	-- V/m (dB S+N/N)
frequency_accuracy = 500.0				-- Hz
band_width         = 12E3				-- Hz
power              = S.watts or 10.0	-- W
goniometer = { isLagElement = true, T1 = 0.3, bias = { { valmin = math.rad(0), valmax = math.rad(360), bias = math.rad(1) } } }
agr = {
	input_signal_deviation   = rangeUtoDb(4E-6, 0.5),
	output_signal_deviation  = 5 - (-4),
	input_signal_linear_zone = 10.0,
	regulation_time          = 0.25,
}

-- DCS lists a radio in its radio menu only if this table is there
GUI = {
	range       = { min = S.min_khz * 1E3, max = S.max_khz * 1E3, step = S.step_khz * 1E3 },
	displayName = S.name,
	AM = true,
	FM = false,
}

function post_initialize()
	dev:set_modulation(MODULATION_AM)
	dev:set_frequency(S.start_khz * 1E3)
end

need_to_be_closed = false
