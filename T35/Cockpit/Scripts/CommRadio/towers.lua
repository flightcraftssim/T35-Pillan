-- The nearest airfields and the frequency of their tower, from the files of the DCS map.
-- Airdromes: name, place and radio of every airfield. Radio.lua, beside the beacon file: the frequencies.

-- DCS's Radio.lua uses names that a cockpit does not have. Here every unknown name stands for itself.
local function load_radios()
	local beacon_file = get_terrain_related_data("beaconsFile") or get_terrain_related_data("beacons")
	local folder = type(beacon_file) == "string" and beacon_file:match("^.*[/\\]")
	local f = folder and loadfile(folder .. "Radio.lua")
	if not f then return {} end
	local env = setmetatable({
		dofile = function() end,
		require = function() return { translate = function(s) return s end } end,
	}, { __index = function(_t, name) return name end })
	setfenv(f, env)()
	local by_id = {}
	for _i, r in pairs(type(rawget(env, "radio")) == "table" and env.radio or {}) do by_id[r.radioId or ""] = r end
	return by_id
end

-- frequency = { [band] = { modulation, Hz }, ... }: the first one that the radio can tune
local function tower_khz(r, on_channel)
	for _band, f in pairs(type(r) == "table" and type(r.frequency) == "table" and r.frequency or {}) do
		local hz = type(f) == "table" and tonumber(f[2]) or tonumber(f)
		if hz and on_channel(hz / 1000) then return hz / 1000 end
	end
end

function comm_radio_towers(x, z, on_channel)
	local near, without = {}, 0
	local ok, problem = pcall(function()
		local by_id = load_radios()
		for _id, a in pairs(get_terrain_related_data("Airdromes") or {}) do
			local p = a.reference_point
			if p and p.x and p.y then
				local khz
				local radios = type(a.radio) == "table" and a.radio or { a.radio }
				for _i, r in pairs(radios) do khz = khz or tower_khz(by_id[r] or r, on_channel) end
				khz = khz or tower_khz(a, on_channel) or tower_khz(radios, on_channel)
				if khz then
					near[#near + 1] = { khz = khz, d = math.sqrt((p.x - x) ^ 2 + (p.y - z) ^ 2), name = tostring(a.display_name or a.code or "?") }
				else
					without = without + 1
				end
			end
		end
	end)
	if #near == 0 then
		if ok and without > 0 then return "No tower on this map has a frequency of this radio." end
		return "No list of towers here. The frequencies are on the F10 map: click the airfield." .. (ok and "" or " " .. tostring(problem))
	end
	table.sort(near, function(a, b) return a.d < b.d end)
	local out = { "Towers:" }
	for i = 1, math.min(#near, 10) do out[#out + 1] = string.format("%.3f MHz   %s   %.0f NM", near[i].khz / 1000, near[i].name, near[i].d / 1852) end
	return table.concat(out, "\n")
end
