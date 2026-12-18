-- bit order:
-- 1-8: repeat count
-- 9:  H flip
-- 10: V flip
-- 11..: tile index

--- @param tiles table
--- @return table
--- @nodiscard
return function (tiles)
	local assert = assert
	local print = print
	local shl = bit.lshift
	local bor = bit.bor

	local tn = 1

	local tile_index
	local tile_h_flip
	local tile_v_flip
	local tile_rotate_90
	local count = 0

	local markers = {}

	while true do
		local next_tile = tiles[tn]
		tn = tn + 1

		local nt_index
		local nt_h_flip
		local nt_v_flip
		local nt_rotate_90

		local need_push = false

		if next_tile then
			nt_index = next_tile.index
			nt_h_flip = next_tile.h_flip
			nt_v_flip = next_tile.v_flip
			nt_rotate_90 = next_tile.rotate_90

			assert(nt_index ~= nil, "missing field `index`")
			assert(nt_h_flip ~= nil, "missing field `h_flip`")
			assert(nt_v_flip ~= nil, "missing field `v_flip`")
			assert(nt_rotate_90 ~= nil, "missing field `rotate_90`")

			-- print("next tile: ", next_tile.index)

			if tile_index and count < 255
			and tile_index == nt_index
			and tile_h_flip == nt_h_flip
			and tile_v_flip == nt_v_flip
			and tile_rotate_90 == nt_rotate_90 then
				-- print("same...")
				count = count + 1
			else
				-- print("new!")
				need_push = true
			end
		end

		if need_push or not next_tile then
			if tile_index then
				local marker = tile_index

				marker = shl(marker, 1)
				marker = bor(marker, tile_rotate_90 and 1 or 0)

				marker = shl(marker, 1)
				marker = bor(marker, tile_v_flip and 1 or 0)

				marker = shl(marker, 1)
				marker = bor(marker, tile_h_flip and 1 or 0)

				marker = shl(marker, 8)
				marker = bor(marker, count)

				markers[#markers+1] = marker
			end

			need_push = false

			if next_tile then
				tile_index = nt_index
				tile_h_flip = nt_h_flip
				tile_v_flip = nt_v_flip
				tile_rotate_90 = nt_rotate_90
				count = 0
				-- proceed
			else
				break
			end
		end
	end

	return markers
end
