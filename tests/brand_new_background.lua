-- Run from the skin root with: lua tests/brand_new_background.lua
local root = "play/brand-new/"
package.path = root .. "?.lua;" .. package.path
local practice = false
package.loaded.main_state = {option = function(id) return id == 1080 and practice end}
skin_config = {
	option = {["ターンテーブルの位置(SP)"] = 900},
	get_path = function() return root .. "customize/dance/001" end
}

for _, file in ipairs({"play5.luaskin", "play7.luaskin"}) do
	package.loaded.play = nil
	practice = false
	local skin = dofile(root .. file)
	local background, shade
	for i, dest in ipairs(skin.destination) do
		if dest.id == "background" then background = dest end
		if dest.id == skin.practice.id then shade = skin.destination[i - 1] end
	end
	assert(background and shade and shade.id == -110, file)
	for _, active in ipairs({false, true}) do
		practice = active
		assert(background.draw == nil or background.draw(), file .. " background hidden")
		assert(shade.draw() == active, file .. " incorrect practice shade")
	end
end
