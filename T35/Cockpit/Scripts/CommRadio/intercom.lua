-- The intercom joins the radio to DCS's radio menu. device_init.lua links it to the radio.
dofile(LockOn_Options.script_path .. "devices.lua")
local dev = GetSelf()

function post_initialize()
	-- a second way to name the radio, for DCS versions where the link in device_init.lua is not enough
	pcall(function()
		dev:set_communicator(devices.COMM_RADIO)
		dev:make_setup_for_communicator(devices.COMM_RADIO)
	end)
	get_param_handle("COMMRADIO_INTERCOM"):set(tostring(dev.link))		-- comm_radio.h finds the device with this
end

need_to_be_closed = false
