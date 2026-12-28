-- Radio beacons of the map for the ADF and the NAV receiver: which one is received on a frequency, and where it is.
-- DCS gives every map a file that fills the table "beacons": frequency in Hz, position in metres, x north and z east.
-- The ranges are estimates. The numbers are DCS's beacon types.
local HOMER = {						-- km
	[8]     = 140,					-- homer
	[4104]  = 140,					-- airport homer
	[4136]  = 140,					-- airport homer with marker
	[16408] = 75,					-- outer homer of a runway
	[16424] = 28,					-- inner homer of a runway
	[65536] = 185,					-- nautical homer
}
local MARKER_BIT = { [4136] = 1, [16408] = 1, [16424] = 2 }		-- these have a marker beacon too: outer, middle
local VOR = { [1] = true, [3] = true, [5] = true }		-- VOR, VOR with DME, VORTAC
local WITH_DME, DME = { [3] = true, [5] = true }, 2
local LOCALIZER, GLIDE_SLOPE = 16640, 16896
local GLIDE_PATH = 3				-- degrees. DCS's files do not give the angle of each runway
local homers, vors, localizers = {}, {}, {}

local function angle(a, b) return (a - b + 180) % 360 - 180 end
local function direction(s, x, z) return math.deg(math.atan2(s.z - z, s.x - x)) % 360 end
local function distance(s, x, z) return math.sqrt((s.x - x) ^ 2 + (s.z - z) ^ 2) end

local function load_map()
	local path = get_terrain_related_data("beacons") or get_terrain_related_data("beaconsFile")
	local f = path and loadfile(path)
	if not f then return end
	f()
	local slopes, dmes = {}, {}
	for _i, b in pairs(beacons or {}) do
		local p = b.position or {}
		local x, y, z = p[1] or p.x, p[2] or p.y or 0, p[3] or p.z
		if not (x and z) and b.positionGeo then
			local q = geo_to_lo_coords(b.positionGeo.latitude, b.positionGeo.longitude)
			x, z = q.x, q.z
		end
		if b.type and b.frequency and x and z then
			local s = { hz = b.frequency, x = x, y = y, z = z, dme = WITH_DME[b.type], ident = b.callsign or "", name = b.display_name or "", course = b.direction }
			if HOMER[b.type] then s.range, s.marker = HOMER[b.type] * 1000, MARKER_BIT[b.type]; homers[#homers + 1] = s
			elseif VOR[b.type] then vors[#vors + 1] = s
			elseif b.type == LOCALIZER then localizers[#localizers + 1] = s
			elseif b.type == GLIDE_SLOPE then s.height = p[2] or p.y; slopes[#slopes + 1] = s
			elseif b.type == DME then dmes[#dmes + 1] = s end
		end
	end
	-- The localizer stands at the far end of the runway and the glide slope beside the touchdown point, so the line from
	-- one to the other tells the approach course from its opposite. If both ends of a runway share a frequency, the glide
	-- slope that belongs to a localizer is the one further away.
	for _i, l in ipairs(localizers) do
		local far = 0
		for _j, g in ipairs(slopes) do
			local d = distance(g, l.x, l.z)
			if math.abs(g.hz - l.hz) < 1000 and d < 6000 and d > far then l.slope, far = g, d end
		end
		if l.slope then
			local rough = direction(l, l.slope.x, l.slope.z)
			l.course = l.course or rough
			if math.abs(angle(l.course, rough)) > 90 then l.course = l.course + 180 end
		elseif l.course then
			l.course = l.course + 180			-- DCS's files give the direction from the runway back to the aircraft on its approach
		end
	end
	for _i, v in ipairs(vors) do			-- a DME that has its own entry beside a VOR
		for _j, m in ipairs(dmes) do
			if math.abs(m.hz - v.hz) < 1000 and distance(m, v.x, v.z) < 2000 then v.dme = true end
		end
	end
end
local ok, problem = pcall(load_map)			-- a map without beacons must not stop the cockpit

-- ADF: direction in degrees from true north, or -1. Of several beacons on one frequency the strongest counts.
function adf_station(khz, x, z)
	local best, strength = -1, 1
	for _i, s in ipairs(homers) do
		if math.abs(s.hz / 1000 - khz) <= 0.6 then
			local d = distance(s, x, z) / s.range
			if d < strength then best, strength = direction(s, x, z), d end
		end
	end
	return best
end

-- The frequency of the nearest beacon in range in kHz, or 0: what the ADF is set to at the start.
function adf_nearest(x, z)
	local best, near = 0, 1e9
	for _i, s in ipairs(homers) do
		local d, khz = distance(s, x, z), math.floor(s.hz / 1000 + 0.5)
		if d < near and d < s.range and khz >= 200 and khz <= 1799 then best, near = khz, d end
	end
	return best
end

-- Marker beacon under the aircraft: 0 none, 1 outer, 2 middle, 3 inner. DCS's homers with a marker have a bit for it in their type.
-- The beam is a cone that opens upwards; on HIGH the receiver hears it twice as far. The sizes are estimates.
function marker_below(x, y, z, high)
	for _i, s in ipairs(homers) do
		if s.marker then
			local up = y - s.y
			if up > 0 and up < (high and 6000 or 3000) and distance(s, x, z) < (120 + 0.35 * up) * (high and 2 or 1) then return s.marker end
		end
	end
	return 0
end

-- Range of a VOR in metres: to the radio horizon, not more than 130 NM
local function horizon(s, y) return math.min(4120 * (math.sqrt(math.max(y - s.y, 0)) + 3), 240000) end

local function slant(s, x, y, z) return math.sqrt(distance(s, x, z) ^ 2 + (y - s.y) ^ 2) end

-- NAV receiver: 0 nothing, 1 VOR, 2 localizer; direction of the station; approach course of the localizer, both true;
-- how many degrees the glide path is above the aircraft, or nil; distance for the DME in metres, or nil
function nav_station(mhz, x, y, z)
	local kind, brg, course, near = 0, 0, 0, 1e9
	local off_path, dme, dme_near = nil, nil, 1e9
	for _i, s in ipairs(vors) do
		local d = distance(s, x, z)
		if s.dme and math.abs(s.hz / 1e6 - mhz) < 0.02 and d < dme_near and d < horizon(s, y) then dme, dme_near = slant(s, x, y, z), d end
		if math.abs(s.hz / 1e6 - mhz) < 0.02 and d < near and d < horizon(s, y) and d > 0.6 * (y - s.y) then		-- nothing in the cone above it
			kind, brg, near = 1, direction(s, x, z), d
		end
	end
	local front = false
	for _i, s in ipairs(localizers) do
		local d = distance(s, x, z)
		if s.course and math.abs(s.hz / 1e6 - mhz) < 0.02 and d < 46000 then
			local b = direction(s, x, z)
			local off = math.abs(angle(b, s.course))
			-- in front of a localizer counts before behind it, then the nearer one
			if (off < 35 or off > 145) and (d < near or off < 35 and not front) and not (front and off > 145) then
				kind, brg, course, near, front = 2, b, s.course % 360, d, off < 35
				off_path, dme = nil, nil
				local g = s.slope
				if g then
					dme = slant(g, x, y, z)			-- the maps list no DME for an ILS: this one stands at the touchdown point
					local out = distance(g, x, z)
					local up = math.deg(math.atan2(y - (g.height or 0), out))
					-- As in the community A-4E-C, far above or below the path the pointers stay at their stop and do not go away.
					-- The lower limit hides them on the ground.
					if g.height and off < 10 and math.abs(angle(direction(g, x, z), s.course)) < 60 and out < 28000 and up > 0.3 and up < 20 then
						off_path = GLIDE_PATH - up
					end
				end
			end
		end
	end
	return kind, brg, course, off_path, dme
end

-- The nearest stations in range, as text
function beacon_list(x, y, z)
	local near = {}
	local function add(list, kind, unit, range)
		for _i, s in ipairs(list) do
			local d = distance(s, x, z)
			if d < range(s) then
				local label = s.slope and "ILS" or s.dme and "VOR/DME" or kind
				near[#near + 1] = { d = d, text = string.format("%s   " .. unit .. "   %s   %s   %.0f NM", label, s.hz / (kind == "ADF" and 1e3 or 1e6), s.ident, s.name, d / 1852) }
			end
		end
	end
	add(homers, "ADF", "%.0f kHz", function(s) return s.range end)
	add(vors, "VOR", "%.2f MHz", function(s) return horizon(s, y) end)
	add(localizers, "LOC", "%.2f MHz", function() return 46000 end)
	table.sort(near, function(a, b) return a.d < b.d end)
	if #near == 0 then
		if #homers + #vors + #localizers > 0 then return "No radio beacon in range." end
		return "No radio beacons on this map." .. (ok and "" or " " .. tostring(problem))
	end
	local out = { "Radio beacons in range:" }
	for i = 1, math.min(#near, 10) do out[#out + 1] = near[i].text end
	return table.concat(out, "\n")
end
