--- @param markers table
--- @return table
--- @nodiscard
return function (markers)
	local assert = assert
	local type = type
	local shr = bit.rshift
	local band = bit.band

	local result = {}

	local t_index = 0
	local t_h_flip = false
	local t_v_flip = false
	local t_rotate_90 = false
	local counter = -1

	local mn = 1

	while true do
		while counter >= 0 do
			result[#result+1] = {
				index = t_index,
				h_flip = t_h_flip,
				v_flip = t_v_flip,
				rotate_90 = t_rotate_90,
			}
			counter = counter - 1
		end

		local marker = markers[mn]
		mn = mn + 1

		if not marker then break end

		assert(type(marker) == "number", "marker is not a number")

		counter = band(marker, 255)

		marker = shr(marker, 8)
		t_h_flip = band(marker, 1) == 1

		marker = shr(marker, 1)
		t_v_flip = band(marker, 1) == 1

		marker = shr(marker, 1)
		t_rotate_90 = band(marker, 1) == 1

		t_index = shr(marker, 1)
	end

	return result
end
