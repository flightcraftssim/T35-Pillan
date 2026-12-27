-- Numbers of the flight model's commands, as in Input/commands.lua and T35-flyable/flight-model/src/aircraft.h.
Keys = {
	Gear = 68, Canopy = 71, FlapsDown = 145, FlapsUp = 146,
	TrimUp = 95, TrimDown = 96, TrimYawLeft = 98, TrimYawRight = 99, ThrottleUp = 1032, ThrottleDown = 1033,
	RpmUp = 10000, RpmDown = 10001, MixtureUp = 10002, MixtureDown = 10003, ParkingBrake = 10009,
	Master = 10010, FuelPump = 10011, MagnetoNext = 10012, MagnetoPrevious = 10013, StarterOn = 10014, StarterOff = 10015,
	SelectorNext = 10016, SelectorPrevious = 10017, LandingLight = 10018, NavLights = 10019, Strobes = 10020,
	BaroUp = 10021, BaroDown = 10022, CourseRight = 10023, CourseLeft = 10024, CardRight = 10025, CardLeft = 10026, GReset = 10027, PitotHeat = 10028, AlternateAir = 10029,
	NavMhzUp = 10030, NavMhzDown = 10031, NavKhzUp = 10032, NavKhzDown = 10033, NavRadial = 10034, NavTransfer = 10035, NavPower = 10036,
	Adf100Up = 10037, Adf100Down = 10038, Adf10Up = 10039, Adf10Down = 10040, Adf1Up = 10041, Adf1Down = 10042, AdfAntenna = 10043, AdfBfo = 10044, AdfPower = 10045,
	ClockSelect = 10046, ClockRun = 10047, ClockReset = 10048, LampTestOn = 10049, LampTestOff = 10050, BeaconList = 10051,
	HdgBugRight = 10052, HdgBugLeft = 10053,
	PanelLightUp = 10054, PanelLightDown = 10055, RadioLightUp = 10056, RadioLightDown = 10057, ConsoleLightUp = 10058, ConsoleLightDown = 10059,
	MapLightUp = 10060, MapLightDown = 10061, CockpitLights = 10062, MapLight = 10063, MapFilter = 10064, NavBright = 10065,
	StarterCover = 10066, Xpdr1000Up = 10067, Xpdr1000Down = 10068, Xpdr100Up = 10069, Xpdr100Down = 10070, Xpdr10Up = 10071, Xpdr10Down = 10072, Xpdr1Up = 10073, Xpdr1Down = 10074,
	XpdrModeNext = 10075, XpdrModePrevious = 10076, XpdrIdent = 10077,
	ChocksPlace = 10078, ChocksRemove = 10079, ChocksToggle = 10080, ChocksIn = 10081, ChocksOut = 10082,
	MicSelect = 10083, CrewDeaf = 10084,		-- audio panel, only for avionics.lua
	EmergencyGearOn = 10085, EmergencyGearOff = 10086,		-- breakers: 10101 to 10143, see breakers.lua
	Alternator = 10087, VoltsOn = 10088, VoltsOff = 10089, HornSilence = 10090, RearPumpNext = 10091, RearPumpPrevious = 10092,
	AdfSwap = 10093, AdfTimer = 10094, AdfReset = 10095, RmiSingle = 10096, RmiDouble = 10097, DmeModeNext = 10098, DmeModePrevious = 10099, Slave = 10100,
	MarkerTestOn = 10150, MarkerTestOff = 10151, MarkerSense = 10152, EgtMarkUp = 10153, EgtMarkDown = 10154, GearLampTestOn = 10155, GearLampTestOff = 10156, SealNext = 10157, SealPrevious = 10158,
}

-- what the mouse sends to avionics.lua
device_commands = {
	-- knobs and levers: the value is how far, + is clockwise or forward
	Baro = 3001, Card = 3002, Course = 3003, Throttle = 3004, Rpm = 3005, Mixture = 3006, Trim = 3007, RudderTrim = 3008,
	Flap = 3009, Magneto = 3010, Selector = 3011, NavMhz = 3012, NavKhz = 3013, NavRadial = 3014,
	Adf100 = 3015, Adf10 = 3016, Adf1 = 3017, DmeMode = 3018, HdgBug = 3019,
	DimPanel = 3047, DimRadio = 3048, DimConsole = 3049, DimMap = 3050,
	-- switches: every click turns them over
	Gear = 3021, Canopy = 3022, Parking = 3023, Master = 3024, Pump = 3025, Landing = 3026, Nav = 3027, Strobe = 3028, GReset = 3029, Pitot = 3031, AlternateAir = 3032,
	NavPower = 3041, AdfPower = 3042, ClockSelect = 3043, ClockRun = 3044, ClockReset = 3045, MapFilter = 3051, NavBright = 3052,
	StarterCover = 3053, XpdrIdent = 3054,
	Mic = 3060,
	Xpdr1000 = 3055, Xpdr100 = 3056, Xpdr10 = 3057, Xpdr1 = 3058, XpdrMode = 3059,		-- knobs
	Starter = 3030, LampTest = 3046, EmergencyGear = 3061, Volts = 3063, GearTest = 3065, MarkerTest = 3077,		-- held
	PumpRear = 3066, EgtMark = 3078, Seal = 3079,		-- turned or moved with the wheel
	Alternator = 3062, HornSilence = 3064, NavTransfer = 3067, AdfAntenna = 3068, AdfBfo = 3069, AdfSwap = 3070, AdfTimer = 3071, AdfReset = 3072,
	Rmi1 = 3073, Rmi2 = 3074, Slave = 3075, MarkerSense = 3076, AudioMkr = 3080,
	Nothing = 3099,			-- gauges
	-- circuit breakers: 3201 to 3243, see breakers.lua
}
