-- Standard radio menu, and the wheel chocks in the menu of the ground crew
local parameters = {
	fighter = false,
	radar = false,
	ECM = false,
	refueling = false,
}
local result = utils.verifyChunk(utils.loadfileIn('Scripts/UI/RadioCommandDialogPanel/Config/LockOnAirplane.lua', getfenv()))(parameters)

local AVIONICS, CHOCKS_PLACE, CHOCKS_REMOVE, CREW_DEAF = 1, 10078, 10079, 10084		-- as in Cockpit/Scripts/devices.lua and command_defs.lua
local G = getfenv(0)

-- DCS's own ground crew gets the request, as in other aircraft. It does not know that the chocks are there after a cold start, and then it
-- does not take them away. So the cockpit script gets the request too.
local function request(place)
	local own = sendMessage.new(Message.wMsgLeaderGroundToggleWheelChocks, place)
	return G.setmetatable({
		perform = function(_self, ...)
			local device = data.base and data.base.GetDevice or G.GetDevice
			if device then G.pcall(function() device(AVIONICS):SetCommand(place and CHOCKS_PLACE or CHOCKS_REMOVE, 1) end) end
			return own:perform(...)
		end,
	}, { __index = own })
end

-- The ground crew is on the intercom. It hears the pilot with the INTERCOM switch on HOT, or through an open canopy.
local MIC, CANOPY, AUDIO = 136, 38, 201						-- arguments of the cockpit model
local function device(n)
	local get = data.base and data.base.GetDevice or G.GetDevice
	return get and get(n)
end
local function heard()
	local ok, answer = G.pcall(function()
		local panel = device(0)
		return panel:get_argument_value(MIC) < 0.5 and panel:get_argument_value(AUDIO) > 0.5 or panel:get_argument_value(CANOPY) > 0.1
	end)
	return not ok or answer							-- if DCS does not tell, nobody is left without a ground crew
end
local function only_if_heard(own)
	return G.setmetatable({
		perform = function(_self, ...)
			if heard() then return own:perform(...) end
			G.pcall(function() device(AVIONICS):SetCommand(CREW_DEAF, 1) end)
		end,
	}, { __index = own })
end
local function guard(menu, done)
	if not menu or done[menu] then return end
	done[menu] = true
	for _i, item in G.pairs(menu.items or {}) do
		if G.type(item) == "table" then
			if G.type(item.command) == "table" and item.command.perform then item.command = only_if_heard(item.command) end
			guard(item.submenu, done)
		end
	end
end

-- Whatever goes wrong here, the rest of the menu must work.
G.pcall(function()
	local menus = data.menus
	menus['Wheel chocks'] = {
		name = _('Wheel chocks'),
		items = {
			[1] = { name = _('Place_'), command = request(true) },
			[2] = { name = _('Remove_'), command = request(false) },
		},
	}
	local items, free = menus['Ground Crew'].items, 1
	while items[free] do free = free + 1 end
	items[free] = { name = _('Wheel chocks'), submenu = menus['Wheel chocks'] }
	guard(menus['Ground Crew'], {})
end)

return result
