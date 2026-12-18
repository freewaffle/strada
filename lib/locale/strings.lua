local strf = string.format
local type = type
local error = error
local pairs = pairs

local strings

local data, err = sys.load_resource("/gres/locale.json")

if data then
	local ok, result = pcall(json.decode, data)
	if ok then
		print("loaded locale file")
		strings = result
	else
		error("failed to load locale file: syntax error", 0)
	end
else
	error(strf("failed to load locale file: %q", err), 0)
end

print("checking locale contents...")

for elem_name, elem in pairs(strings) do
	if type(elem.en) ~= "string" then
		error(strf("locale element %q: at least \"en\" variant must be declared", elem_name), 0)
	end

	for var_name, var in pairs(elem) do
		local var_type = type(var)
		if var_type ~= "string" then
			error(strf("locale element %q, variant %q: expected string, got %s", elem_name, var_name, var_type), 0)
		end
	end
end

print("finished checking locale contents")

return strings
