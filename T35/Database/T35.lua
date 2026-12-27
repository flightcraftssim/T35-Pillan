-- ENAER T-35C Pillan: aircraft definition. The player flies the flight model in bin/T35_FM.dll; SFM_Data below is used
-- by AI aircraft only.
-- Positions are metres from the model origin (near the centre of gravity, 1.00 m above
-- the ground): X forward, Y up, Z right.
--
-- Figures from ENAER's technical specification and T-35 brochure: size, 930 kg empty and 1338 kg maximum mass, 311 km/h at sea level, 241 kt never-exceed,
-- 68 / 62 kt stall, 7.75 m/s climb, 5839 m ceiling, +6 / -3 g, 1204 km range with 45 minutes in reserve, 200 kg of usable fuel, 5.6 hours at 55% power. Drag and thrust
-- are fitted to those numbers; T35-source/ai_performance.py recomputes them from this file.

T35 = {
	Name        = "T35",
	DisplayName = _("T-35 Pillán"),
	Picture     = "T35.png",
	Rate        = 10,
	Shape       = "T35",
	livery_entry = "T35",
	WorldID     = WSTYPE_PLACEHOLDER,

	shape_table_data = {
		{
			file        = "T35",
			life        = 6,
			vis         = 2,
			desrt       = "T35_destr",
			fire        = { 180, 1 },
			username    = "T35",
			index       = WSTYPE_PLACEHOLDER,
			classname   = "lLandPlane",
			positioning = "BYNORMAL",
		},
		{ name = "T35_destr", file = "T35_destr", fire = { 180, 1 } },
	},

	mapclasskey = "P0091000029",
	attribute   = { wsType_Air, wsType_Airplane, wsType_Cruiser, WSTYPE_PLACEHOLDER, "Transports" },
	Categories  = {},

	-- size
	length = 8.00, height = 2.64, wing_span = 8.84, wing_area = 13.69,
	wing_tip_pos = { -0.35, 0.24, 4.42 },
	wing_type = FIXED_WING,
	RCS = 2,

	-- mass, kg. M_empty = 930 kg aircraft and 172 kg for the two pilots
	M_empty = 1102, M_nominal = 1250, M_max = 1338, M_fuel_max = 200,
	defFuelRatio = 0.75,

	-- AI flight limits, m/s
	H_max = 5840,
	CAS_min = 39, V_opt = 74, V_take_off = 37, V_land = 38,
	V_max_sea_level = 86.4, V_max_h = 86, Vy_max = 7.75, Mach_max = 0.364,
	Ny_min = -3.0, Ny_max = 6.0, Ny_max_e = 5.0,
	AOA_take_off = 0.14, bank_angle_max = 60, flaps_maneuver = 0.5,
	average_fuel_consumption = 0.0099, range = 1204,

	-- engine
	sounderName = "Aircraft/Planes/T35",		-- Sounds/Sounders/: the engine as heard outside
	engines_count = 1,
	thrust_sum_max = 561, thrust_sum_ab = 561,            -- kgf
	has_afteburner = false, has_speedbrake = false, has_thrustReverser = false,
	has_differential_stabilizer = false,
	IR_emission_coeff = 0.01, IR_emission_coeff_ab = 0,
	propellorShapeType = "1ARG_2PHASE",                   -- argument 407
	engines_nozzles = {
		{ pos = { 1.06, -0.44, 0.255 }, elevation = -20, diameter = 0.05, exhaust_length_ab = 0.1, exhaust_length_ab_K = 0.3, smokiness_level = 0.0 },
	},

	-- landing gear, retractable: arguments 0, 3 and 5. Heights are with the legs hanging free
	tand_gear_max = 0.466,                                -- the nose wheel turns 25 degrees
	nose_gear_pos = { 1.693, -1.05, 0 },
	nose_gear_wheel_diameter = 0.356,
	nose_gear_amortizer_direct_stroke = 0,
	nose_gear_amortizer_reversal_stroke = -0.10,
	nose_gear_amortizer_normal_weight_stroke = -0.05,
	main_gear_pos = { -0.287, -1.06, 1.505 },
	main_gear_wheel_diameter = 0.432,
	main_gear_amortizer_direct_stroke = 0,
	main_gear_amortizer_reversal_stroke = -0.12,
	main_gear_amortizer_normal_weight_stroke = -0.06,

	mechanimations = {
		Door0 = {                                                 -- canopy
			{ Transition = { "Close", "Open" }, Sequence = { { C = { { "Arg", 38, "to", 1.0, "in", 2.0 } } } }, Flags = { "Reversible" } },
			{ Transition = { "Open", "Close" }, Sequence = { { C = { { "Arg", 38, "to", 0.0, "in", 2.0 } } } }, Flags = { "Reversible", "StepsBackwards" } },
			{ Transition = { "Close", "Board" }, Sequence = { { C = { { "Arg", 38, "to", 1.0, "in", 2.0 } } } }, Flags = { "Reversible" } },
			{ Transition = { "Board", "Close" }, Sequence = { { C = { { "Arg", 38, "to", 0.0, "in", 2.0 } } } }, Flags = { "Reversible", "StepsBackwards" } },
		},
	},

	HumanCockpit = false,
	HumanCockpitPath = current_mod_path .. "/Cockpit/",

	crew_size = 2,
	crew_members = {
		{ ejection_seat_name = 0, drop_canopy_name = 0, pos = { -0.02, 0.79, 0 }, bailout_arg = -1, canopy_arg = 38,		-- the canopy lets outside sounds in; without the number a seat counts as open
		  role = "pilot",   role_display_name = _("Student") },
		{ ejection_seat_name = 0, drop_canopy_name = 0, pos = { -1.15, 1.01, 0 }, bailout_arg = -1, canopy_arg = 38, role = "instructor", role_display_name = _("Instructor") },		-- for the player too: keys 1 and 2 (Input/commands.lua), view 2 (Views.lua)
	},

	detection_range_max = 0,
	radar_can_see_ground = false,
	CanopyGeometry = { azimuth = { -120.0, 120.0 }, elevation = { -40.0, 50.0 } },
	HumanRadio = { frequency = 122.8, editable = true, minFrequency = 118.0, maxFrequency = 136.975, modulation = MODULATION_AM },
	passivCounterm = {
		CMDS_Edit = false, SingleChargeTotal = 0,
		chaff = { default = 0, increment = 0, chargeSz = 1 },
		flare = { default = 0, increment = 0, chargeSz = 1 },
	},

	stores_number = 0,
	Pylons = {},
	Tasks = { aircraft_task(Transport) },
	DefaultTask = aircraft_task(Transport),

	-- What a mission can break: the list of failures of the aircraft in the Mission Editor, and the trigger action SET FAILURE.
	-- The names are those in T35-flyable/flight-model/src/failures.h. All are off until a mission turns them on.
	-- Those of the circuit breakers are added at the end of this file.
	Failures = {
		{ id = "engine_stop",         label = _("ENGINE: stops, no restart"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "engine_rough",        label = _("ENGINE: runs rough, loses power"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "engine_fire",         label = _("ENGINE: fire"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "oil_leak",            label = _("ENGINE: oil leak"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "propeller_governor",  label = _("ENGINE: propeller governor"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "magneto_left",        label = _("ENGINE: left magneto"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "magneto_right",       label = _("ENGINE: right magneto"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "air_intake_ice",      label = _("ENGINE: ice in the air intake"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "fuel_pump_engine",    label = _("FUEL: engine-driven pump"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "fuel_pump_electric",  label = _("FUEL: electric pump"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "fuel_feed_left",      label = _("FUEL: left tank does not feed"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "fuel_feed_right",     label = _("FUEL: right tank does not feed"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "fuel_leak_left",      label = _("FUEL: leak in the left tank"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "fuel_leak_right",     label = _("FUEL: leak in the right tank"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "alternator",          label = _("ELECTRICAL: alternator"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "electrical_total",    label = _("ELECTRICAL: everything"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "electrical_fire", label = _("ELECTRICAL: fire in a circuit"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "alternator_trip", label = _("ELECTRICAL: alternator trips off, its switch resets it"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "trim_runaway", label = _("ELECTRICAL: elevator trim runs away, nose down"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "gear_hydraulics",     label = _("GEAR: hydraulic pressure lost, gear drops"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "gear_lever",          label = _("GEAR: does not follow the lever"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "gear_leg_nose",       label = _("GEAR: nose leg stuck"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "gear_leg_left",       label = _("GEAR: left leg stuck"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "gear_leg_right",      label = _("GEAR: right leg stuck"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "flap_motor",          label = _("FLAPS: motor"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "brake_left",          label = _("BRAKES: left"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "brake_right",         label = _("BRAKES: right"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "pitot_ice",           label = _("INSTRUMENTS: ice in the pitot tube"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "static_port",         label = _("INSTRUMENTS: static port blocked"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "vacuum_pump",         label = _("INSTRUMENTS: vacuum pump"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "adf_receiver",         label = _("INSTRUMENTS: ADF receiver"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "nav_receiver",         label = _("INSTRUMENTS: VOR receiver"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "glide_slope",          label = _("INSTRUMENTS: glide slope receiver"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "dme",                  label = _("INSTRUMENTS: DME"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "comm_radio",           label = _("INSTRUMENTS: COMM radio"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
		{ id = "hsi_compass",          label = _("INSTRUMENTS: compass of the HSI"), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
	},

	-- damage: the argument hides the part, a droppable part falls as debris
	Damage = verbose_to_dmg_properties({
		["ENGINE_L"]             = { args = { 168 }, critical_damage = 2 },
		["COCKPIT"]              = { args = { 65 },  critical_damage = 2 },
		["FUSELAGE_LEFT_SIDE"]   = { args = { 154 }, critical_damage = 3 },
		["FUSELAGE_RIGHT_SIDE"]  = { args = { 153 }, critical_damage = 3 },
		["WING_L_OUT"]           = { args = { 223 }, critical_damage = 2, deps_cells = { "AILERON_L" } },
		["WING_R_OUT"]           = { args = { 213 }, critical_damage = 2, deps_cells = { "AILERON_R" } },
		["WING_L_CENTER"]        = { args = { 224 }, critical_damage = 3, deps_cells = { "WING_L_OUT" } },
		["WING_R_CENTER"]        = { args = { 214 }, critical_damage = 3, deps_cells = { "WING_R_OUT" } },
		["WING_L_IN"]            = { args = { 225 }, critical_damage = 3, deps_cells = { "WING_L_CENTER", "FLAP_L_IN" }, droppable = true, droppable_shape = "T35_wing_L" },
		["WING_R_IN"]            = { args = { 215 }, critical_damage = 3, deps_cells = { "WING_R_CENTER", "FLAP_R_IN" }, droppable = true, droppable_shape = "T35_wing_R" },
		["AILERON_L"]            = { args = { 226 }, critical_damage = 1 },
		["AILERON_R"]            = { args = { 216 }, critical_damage = 1 },
		["FLAP_L_IN"]            = { args = { 227 }, critical_damage = 1 },
		["FLAP_R_IN"]            = { args = { 217 }, critical_damage = 1 },
		["FIN_L_TOP"]            = { args = { 244 }, critical_damage = 2, deps_cells = { "RUDDER" } },
		["RUDDER"]               = { args = { 247 }, critical_damage = 1 },
		["STABILIZER_L_OUT"]     = { args = { 236 }, critical_damage = 2, deps_cells = { "ELEVATOR_L" } },
		["STABILIZER_R_OUT"]     = { args = { 234 }, critical_damage = 2, deps_cells = { "ELEVATOR_R" } },
		["ELEVATOR_L"]           = { args = { 240 }, critical_damage = 1 },
		["ELEVATOR_R"]           = { args = { 238 }, critical_damage = 1 },
		["TAIL"]                 = { args = { 159 }, critical_damage = 3, deps_cells = { "FIN_L_TOP", "STABILIZER_L_OUT", "STABILIZER_R_OUT" } },
		["TAIL_BOTTOM"]          = { args = { 156 }, critical_damage = 3 },
		["WHEEL_F"]              = { args = { 134 }, critical_damage = 1 },
		["WHEEL_L"]              = { args = { 136 }, critical_damage = 1 },
		["WHEEL_R"]              = { args = { 135 }, critical_damage = 1 },
	}),
	DamageParts = { [1000 + 35] = "T35_wing_L", [1000 + 36] = "T35_wing_R" },
	fires_pos = {
		{ -0.3, -0.2,  0.0 }, { -0.3, -0.1,  0.9 }, { -0.3, -0.1, -0.9 },
		{ -0.3, 0.0,  2.2 }, { -0.3, 0.0, -2.2 }, { -0.3, 0.1,  3.4 }, { -0.3, 0.1, -3.4 },
		{  1.6, 0.2,  0.0 }, {  1.6, 0.2,  0.0 }, {  1.2, -0.3, 0.0 }, {  1.2, -0.3, 0.0 },
	},

	lights_data = {
		typename = "collection",
		lights = {
			[WOLALIGHT_NAVLIGHTS] = { typename = "collection", lights = {
				{ typename = "argumentlight", argument = 190 },
				{ typename = "argumentlight", argument = 191 },
				{ typename = "argumentlight", argument = 192 },
			} },
			[WOLALIGHT_BEACONS] = { typename = "collection", lights = {
				{ typename = "argnatostrobelight", argument = 200, period = 1.2, flash_time = 0.1 },
			} },
			-- The beam is a light in the model itself: DCS switches on "Spot" lights listed here for the AI only.
			[WOLALIGHT_LANDING_LIGHTS] = { typename = "collection", lights = { { typename = "argumentlight", argument = 51 } } },
			[WOLALIGHT_TAXI_LIGHTS] = { typename = "collection", lights = { { typename = "argumentlight", argument = 51 } } },
		},
	},

	SFM_Data = {
		aerodynamics = {
			Cy0 = 0.15, Mzalfa = 5.0, Mzalfadt = 0.9, kjx = 2.3, kjz = 0.00125, Czbe = -0.016,
			cx_gear = 0.020,
			cx_flap = 0.060, cy_flap = 0.236, cx_brk = 0.0,
			table_data = {
				--  M     Cx0    Cya    B      B4       Omxmax Aldop Cymax
				{ 0.00, 0.0298, 0.075, 0.0743, 0.00001, 0.40, 15.5, 1.299 },
				{ 0.05, 0.0298, 0.075, 0.0743, 0.00001, 0.90, 15.5, 1.299 },
				{ 0.10, 0.0298, 0.075, 0.0743, 0.00001, 1.60, 15.5, 1.299 },
				{ 0.20, 0.0298, 0.075, 0.0743, 0.00001, 2.20, 15.5, 1.299 },
				{ 0.30, 0.0300, 0.076, 0.0745, 0.00001, 2.20, 15.0, 1.280 },
				{ 0.40, 0.0330, 0.077, 0.0760, 0.00001, 1.60, 13.5, 1.200 },
				{ 0.50, 0.0420, 0.079, 0.0800, 0.00001, 1.00, 12.0, 1.100 },
			},
		},
		engine = {
			-- A jet for DCS, because only a jet's built-in sound can be replaced: the T-35 brings its own piston engine sound
			-- (Sounds/Sounders outside, Cockpit/Scripts/engine_sound.lua inside, silent files in Sounds/sdef/Aircrafts/Engines/T35).
			-- The table below is thrust, so the AI flies the same. DCS's turboprop sound comes back with type = "TurboProp".
			type = "TurboFan",
			sound_name = {},
			Nmg = 25.0, MinRUD = 0, MaxRUD = 1, MaksRUD = 1, ForsRUD = 1,
			Nominal_RPM = 2700, Nominal_Fan_RPM = 2700,
			hMaxEng = 6.5, dcx_eng = 0.002, cemax = 0.263, cefor = 0.263,
			dpdh_m = 260, dpdh_f = 260,
			table_data = {
				--  M    thrust, N
				{ 0.000, 5500, 5500 },
				{ 0.050, 4950, 4950 },
				{ 0.100, 4020, 4020 },
				{ 0.132, 3510, 3510 },
				{ 0.150, 3190, 3190 },
				{ 0.200, 2560, 2560 },
				{ 0.254, 2071, 2071 },
				{ 0.300, 1700, 1700 },
				{ 0.350, 1360, 1360 },
				{ 0.400, 1020, 1020 },
				{ 0.500, 480, 480 },
				{ 0.600, 0, 0 },
			},
		},
	},
}

-- The collision lines share the damage record of the part they run through
local cells = T35.Damage.cell_indices or {}
T35.Damage.cell_indices = cells
cells.Line_NOSE     = cells.ENGINE_L or 11
cells.Line_WING_L   = cells.WING_L_IN or 35
cells.Line_WING_R   = cells.WING_R_IN or 36
cells.Line_STABIL_L = cells.STABILIZER_L_OUT or 45
cells.Line_STABIL_R = cells.STABILIZER_R_OUT or 46
cells.Line_KIL_R    = cells.FIN_L_TOP or 39

dofile(current_mod_path .. "/Cockpit/Scripts/breakers.lua")
breaker_failures(T35.Failures)			-- one or two for every circuit breaker

add_aircraft(T35)
