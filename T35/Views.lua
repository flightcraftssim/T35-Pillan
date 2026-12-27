-- Seat 1 is the front one, seat 2 the rear one: 1.14 m of station further aft and 220 mm higher (ENAER brochure). The origin of the cockpit model is the design eye point of the front seat, so CockpitLocalPoint is the place of
-- the eyes in the aircraft (metres from the aircraft model's origin: forward, up, right) and EyePoint is zero.
ViewSettings = {
	Cockpit = {
		[1] = {
			CameraViewAngleLimits  = { 20.0, 140.0 },
			CockpitLocalPoint      = { 0.001, 0.79, 0.0 },
			CameraAngleRestriction = { false, 90.0, 0.5 },
			CameraAngleLimits      = { 200.0, -80.0, 90.0 },
			EyePoint               = { 0.0, 0.0, 0.0 },
			ShoulderSize           = 0.2,
			Allow360rotation       = false,
			limits_6DOF            = { x = { -0.12, 0.38 }, y = { -0.35, 0.16 }, z = { -0.24, 0.24 }, roll = 90.0 },
		},
		[2] = {
			CameraViewAngleLimits  = { 20.0, 140.0 },
			CockpitLocalPoint      = { -1.130, 1.01, 0.0 },
			CameraAngleRestriction = { false, 90.0, 0.5 },
			CameraAngleLimits      = { 200.0, -80.0, 90.0 },
			EyePoint               = { 0.0, 0.0, 0.0 },
			ShoulderSize           = 0.2,
			Allow360rotation       = false,
			limits_6DOF            = { x = { -0.10, 0.34 }, y = { -0.35, 0.08 }, z = { -0.20, 0.20 }, roll = 90.0 },		-- less room under the canopy
		},
	},
	Chase  = { LocalPoint = { -5.0, 1.6, 0.0 }, AnglesDefault = { 0.0, -8.0 } },
	Arcade = { LocalPoint = { -16.0, 4.0, 0.0 }, AnglesDefault = { 0.0, -8.0 } },
}

local function view(fov, h, v, x, y, z)
	return { viewAngle = fov, hAngle = h, vAngle = v, x_trans = x or 0.0, y_trans = y or 0.0, z_trans = z or 0.0, rollAngle = 0.0 }
end
-- down: how much lower the panel lies for the eyes, degrees
local function snap_views(down)
	return {
		[1] = view(55, 0, -30 - down, 0.12, -0.05),               -- flight instruments
		[2] = view(50, 32, -40 - down, 0.10, -0.05),              -- landing gear, flaps, fuel pump
		[3] = view(50, -32, -40 - down, 0.10, -0.05),             -- master, magnetos, starter, lights
		[4] = view(60, 60, -62 - down, 0.0, 0.0),                 -- throttle quadrant, fuel selector, trims
		[5] = view(80, 90, -10 - down), [6] = view(80, -90, -10 - down), [7] = view(80, 45, -10 - down), [8] = view(80, -45, -10 - down),
		[9] = view(80, 140, -10 - down), [10] = view(80, -140, -10 - down),
		[11] = view(60, 10, -30 - down), [12] = view(60, -10, -30 - down),
		[13] = view(80, 0, -14 - down),                           -- default
	}
end
SnapViews = { [1] = snap_views(0), [2] = snap_views(4) }
