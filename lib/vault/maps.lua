local type = type
local pairs = pairs
local error = error

local file = sys.get_save_file("strada", "maps")
local maps = sys.load(file)

for key, data in pairs(maps) do
	if type(key) ~= "string" then
		error("vault.maps: invalid key type, expected string", 0)
	end

	if type(data) ~= "table" then
		error("vault.maps: invalid data type, expected table", 0)
	end
end

return maps
