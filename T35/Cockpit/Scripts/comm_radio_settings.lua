-- The COMM half of the King KX-165 of the Pillan (T-35B flight manual, 4.2.3), for the scripts in CommRadio/. That folder comes from comm-radio/ and is the same for every mod.
COMM_RADIO = {
	name      = "VHF COMM",
	min_khz   = 118000,
	max_khz   = 136975,
	step_khz  = 25,
	start_khz = 122800,				-- as HumanRadio in Database/T35.lua
	standby_khz = 118100,
	watts     = 10,
	power     = "T35_COMM_POWER",	-- from the flight model
	headset   = "T35_HEADSET",		-- the INTERCOM switch on COLD, with electricity (avionics.lua)
	lit       = "T35_COMM_LIT",
	figures   = { "T35_COMM_F1", "T35_COMM_F2", "T35_COMM_F3", "T35_COMM_F4", "T35_COMM_F5" },
	standby   = { "T35_COMM_S1", "T35_COMM_S2", "T35_COMM_S3", "T35_COMM_S4", "T35_COMM_S5" },
	transmits = "T35_COMM_TX",	-- the window has no room for the last 5 of 122.825
	turns     = { mhz = "T35_COMM_TURN_MHZ", khz = "T35_COMM_TURN_KHZ" },		-- the knobs turn, 18 notches for once round
	still_arg = 305,				-- as DETENT in clickabledata.lua
	points    = { mhz = "PNT_COMM_MHZ", khz = "PNT_COMM_KHZ", power = "PNT_COMM_POWER", swap = "PNT_COMM_SWAP" },
}
