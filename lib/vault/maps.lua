local type = type
local pairs = pairs
local error = error
local strf = string.format

local file = sys.get_save_file("strada", "maps")
local maps = sys.load(file)

local counter = 0

for index, data in ipairs(maps) do
	if type(data) ~= "table" then
		error(strf("vault.maps: %d: invalid data type, expected table", index), 0)
	end

	counter = counter + 1
end

print(strf("%d user maps", counter))

return maps
