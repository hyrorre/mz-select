local parts = {}

local function load()

	local pos = {
		button1 = {430, 955},
		button2 = {430, 920},
		button3 = {540, 955},
		button4 = {650, 920},
		button5 = {760, 920}
	}
	
	parts.source = {
			{id = "src-default-exoption-parts", path = "customize/advanced/default_exoption2/parts.png"},
		}
		
	parts.image = {
		{id = "default_exnote_button",		src = "src-default-exoption-parts", x = 0, y = 0, w = 100, h = 100, divy = 4, len = 4, ref = 350, act = 350},
		{id = "default_lnmod_button",		src = "src-default-exoption-parts", x = 100, y = 0, w = 100, h = 150, divy = 6, len = 6, ref = 353, act = 353},
		{id = "default_constant_button",	src = "src-default-exoption-parts", x = 200, y = 0, w = 100, h = 50, divy = 2, len = 2, ref = 400, act = 400},
		{id = "default_7to9_button",		src = "src-default-exoption-parts", x = 300, y = 0, w = 100, h = 175, divy = 7, len = 7, ref = 360, act = 360},
		{id = "default_7to9SC_button",		src = "src-default-exoption-parts", x = 400, y = 0, w = 100, h = 75, divy = 3, len = 3, ref = 361, act = 361},
		{id = "default_exoption_rect",		src = "src-default-exoption-parts", x = 100, y = 150, w = 100, h = 25}
	}
	
	parts.destination = {
		{id = "default_exnote_button",		dst = {{x = pos.button1[1], y = pos.button1[2], w = 100, h = 25}}},
		{id = "default_lnmod_button",		dst = {{x = pos.button2[1], y = pos.button2[2], w = 100, h = 25}}},
		{id = "default_constant_button",	dst = {{x = pos.button3[1], y = pos.button3[2], w = 100, h = 25}}}, -- 表示に反映されない ボタンとしては機能している
		{id = "default_7to9_button",		dst = {{x = pos.button4[1], y = pos.button4[2], w = 100, h = 25}}},
		{id = "default_7to9SC_button",		dst = {{x = pos.button5[1], y = pos.button5[2], w = 100, h = 25}}},
		{id = "default_exoption_rect",		dst = {{x = pos.button1[1], y = pos.button1[2], w = 100, h = 25}}, mouseRect = {x = 0, y = 0, w = 100, h = 25}},
		{id = "default_exoption_rect",		dst = {{x = pos.button2[1], y = pos.button2[2], w = 100, h = 25}}, mouseRect = {x = 0, y = 0, w = 100, h = 25}},
		{id = "default_exoption_rect",		dst = {{x = pos.button3[1], y = pos.button3[2], w = 100, h = 25}}, mouseRect = {x = 0, y = 0, w = 100, h = 25}},
		{id = "default_exoption_rect",		dst = {{x = pos.button4[1], y = pos.button4[2], w = 100, h = 25}}, mouseRect = {x = 0, y = 0, w = 100, h = 25}},
		{id = "default_exoption_rect",		dst = {{x = pos.button5[1], y = pos.button5[2], w = 100, h = 25}}, mouseRect = {x = 0, y = 0, w = 100, h = 25}}
	}	
	
	return parts	
end

return {
	parts = parts,
	load = load
}