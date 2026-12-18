local function assoc(name)
	return {
		name = name,
		hash = hash(name)
	}
end

local ASSOCS = {
	[1] = assoc "water",
	[2] = assoc "road",
	[10] = assoc "grass",
	[11] = assoc "sand",

	[15] = assoc "building_regular_square",
	[16] = assoc "building_regular_wall",
	[17] = assoc "building_regular_dwall",
	[18] = assoc "building_regular_corner",
	[19] = assoc "building_regular_semisquare",
	[20] = assoc "building_regular_rcorner",
	[21] = assoc "building_regular_fill",

	[22] = assoc "building_living_square",
	[23] = assoc "building_living_wall",
	[24] = assoc "building_living_dwall",
	[25] = assoc "building_living_corner",
	[26] = assoc "building_living_semisquare",
	[27] = assoc "building_living_rcorner",
	[28] = assoc "building_living_fill",

	[29] = assoc "building_market_square",
	[30] = assoc "building_market_wall",
	[31] = assoc "building_market_dwall",
	[32] = assoc "building_market_corner",
	[33] = assoc "building_market_semisquare",
	[34] = assoc "building_market_rcorner",
	[35] = assoc "building_market_fill",

	[36] = assoc "building_culture_square",
	[37] = assoc "building_culture_wall",
	[38] = assoc "building_culture_dwall",
	[39] = assoc "building_culture_corner",
	[40] = assoc "building_culture_semisquare",
	[41] = assoc "building_culture_rcorner",
	[42] = assoc "building_culture_fill",

	[43] = assoc "building_factory_square",
	[44] = assoc "building_factory_wall",
	[45] = assoc "building_factory_dwall",
	[46] = assoc "building_factory_corner",
	[47] = assoc "building_factory_semisquare",
	[48] = assoc "building_factory_rcorner",
	[49] = assoc "building_factory_fill",
}

local invalid = assoc "invalid"

-- X/Y mirroring and rotation are disabled for tiles that have
-- their index here because they don't give visual difference.
local useless_transforms = {
	-1, -- none
	0,  -- eraser
	1,  -- water
	2,  -- road
}

--- this module is used to associate tiles from `default.tilesource`
--- with images in `minitiles.atlas`.
--- 
--- using `get` function, a table can be obtained, containing `name`
--- and `hash` fields, one for displaying the tile name and one for
--- use in `play_animation` function.
---
--- it can also be used to deny choosing tiles that intended to be used
--- only by the game, for example, tiles 3-8. `is_valid` function returns
--- whether this tile can be touched or not.
---
--- various helper functions also included. there are tiles that doesn't
--- give visual difference when mirrored by X or Y axis or rotated
--- (in one word, transformed). `can_be_transformed` function can say
--- does transforms give difference for the specified tile.
local M = {}

--- @param index integer
function M.get(index)
	return ASSOCS[index] or invalid
end

--- @param index integer
function M.is_valid(index)
	return ASSOCS[index] ~= nil
end

--- @param tile integer
function M.can_be_transformed(tile)
	local ipairs = ipairs
	
	-- nt == non-transformable
	for _, nt_tile in ipairs(useless_transforms) do
		if nt_tile == tile then
			return false
		end
	end
	
	return true
end

return M
