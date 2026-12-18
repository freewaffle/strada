local strings = require "lib.locale.strings"
local language = require "lib.locale.language"

local error = error
local strf = string.format

local cache = {}

--- @param elem_name string
--- @return string
return function (elem_name)
	local cached = cache[elem_name]
	if cached then return cached end

	local elem = strings[elem_name]

	if not elem then
		error(strf("unable to find element with code %q", elem_name), 2)
	end

	local variant = elem[language] or elem.en
	cache[elem_name] = variant
	return variant
end
