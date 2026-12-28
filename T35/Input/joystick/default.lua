dofile(folder .. "../../Cockpit/Scripts/breakers.lua")		-- before commands.lua, which uses it. Only this file knows "folder"
dofile(folder .. "../commands.lua")
local res = external_profile("Config/Input/Aircrafts/common_joystick_binding.lua")
join(res.keyCommands, t35_bindings(false))
dofile(folder .. "../comm_radio.lua")
comm_radio_bindings(res, false)
join(res.axisCommands, {
	{ combos = defaultDeviceAssignmentFor("roll"),   action = iCommandPlaneRoll,         name = _('Roll') },
	{ combos = defaultDeviceAssignmentFor("pitch"),  action = iCommandPlanePitch,        name = _('Pitch') },
	{ combos = defaultDeviceAssignmentFor("rudder"), action = iCommandPlaneRudder,       name = _('Rudder') },
	{ combos = defaultDeviceAssignmentFor("thrust"), action = iCommandPlaneThrustCommon, name = _('Throttle') },
	{ action = T35_CMD.RpmAxis,        name = _('Propeller rpm lever') },
	{ action = T35_CMD.MixtureAxis,    name = _('Mixture lever') },
	{ action = T35_CMD.BrakeAxis,      name = _('Wheel brakes') },
	{ action = T35_CMD.BrakeLeftAxis,  name = _('Wheel brake left') },
	{ action = T35_CMD.BrakeRightAxis, name = _('Wheel brake right') },
})
return res
