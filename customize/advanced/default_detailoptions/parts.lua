-- BMZ declarative detail menu. Coordinates below use a top-left origin.
local function load()
	if not bmz or bmz.get_option("bmz_detail_menu", "0") ~= "1"
			or bmz.get_option("bmz_detail_options", "0") ~= "1" then return nil end
	local prefix = "mz_detail_"
	local function id(name) return prefix .. name end
	local menu = {id = id("menu"), slots = 7, center = 3, step = {274, 0}, raise = 24,
		overscanStart = 300, transition = {dx = -1920, time = 300, acc = 2}, choicePositions = {}}
	for choice = 0, 7 do menu.choicePositions[choice + 1] = {0, -choice * 50} end
	local parts = {
		bmzDetailMenu = menu,
		source = {
			{id = id("art"), path = "customize/advanced/default_detailoptions/detail-options.png"},
			{id = id("panel"), path = "customize/advanced/default_optionpanel4/panel2.png"},
		},
		font = {
			{id = id("font"), path = "customize/advanced/default_commonparts/font/mgenplus-1c-bold.ttf"},
			{id = id("choices"), path = "customize/advanced/default_detailoptions/choices.fnt"},
		},
		panel = {
			{id = id("shade"), color = "000000A8"},
			{id = id("footer"), color = "00000070"},
			{id = id("black"), color = "000000FF"},
		},
		image = {{id = id("hit"), src = -1, w = 1, h = 1}},
		imageset = {}, text = {}, destination = {},
	}
	local function sprite(name, x, y, w, h, source)
		table.insert(parts.image, {id = id(name), src = id(source or "art"), x = x, y = y, w = w, h = h})
	end
	local categories = {0, 0, 1, 0, 2, 4, 3, 0, 1}
	local function cards(name, y, w, h)
		local images = {}
		for index = 0, 4 do sprite(name .. index, index * 260, y, w, h) end
		for _, index in ipairs(categories) do table.insert(images, id(name .. index)) end
		table.insert(parts.imageset, {id = id(name), images = images})
	end
	cards("fill", 0, 258, 550)
	cards("rim", 552, 258, 550)
	sprite("button", 0, 1104, 246, 50)
	sprite("cursor", 0, 1156, 246, 50)
	sprite("edge", 326, 153, 179, 1, "panel")

	local function text(name, size, align, font, outline)
		table.insert(parts.text, {id = id(name), font = id(font or "font"), size = size,
			align = align or 0, overflow = 1,
			outlineColor = outline and "000000FF" or nil, outlineWidth = outline})
	end
	text("label", 20, 1, nil, 2)
	text("caption", 14, 1)
	text("status", 18, 1)
	text("external", 21, 1)
	text("choice", 21, 1, "choices")
	text("scoreChoice", 21, 1)
	text("category", 22)
	text("value", 21, 2)
	text("description", 22)
	text("auxiliary", 22)
	text("reason", 21)

	local function layer(name, x, y, w, h, options)
		local entry = options or {}
		local frame = {x = x, y = 1080 - y - h, w = w, h = h, a = entry.alpha}
		if entry.color then frame.r, frame.g, frame.b = table.unpack(entry.color) end
		entry.destination = {id = id(name), dst = {frame}, blend = entry.blend}
		entry.color, entry.alpha, entry.blend = nil, nil, nil
		return entry
	end
	menu.background = {{
		open = {id = id("shade"), loop = 300,
			dst = {{time = 0, x = 0, y = 0, w = 1920, h = 1080, a = 0}, {time = 300, a = 255}}},
		close = {id = id("shade"), loop = -1,
			dst = {{time = 0, x = 0, y = 0, w = 1920, h = 1080, a = 255}, {time = 300, a = 0}}},
	}}
	menu.rows = {
		layer("hit", 9, 180, 258, 550, {action = "select"}),
		layer("fill", 9, 180, 258, 550, {bind = "category"}),
		layer("rim", 9, 180, 258, 550, {bind = "category", alpha = 92}),
		layer("rim", 9, 180, 258, 550, {bind = "category", when = {"selected"}}),
		layer("label", 138, 190, 238, 24, {bind = "label"}),
		layer("caption", 138, 216, 238, 16, {bind = "caption"}),
		layer("status", 138, 699, 238, 22, {bind = "status", color = {223, 197, 143}}),
		layer("external", 138, 652, 238, 30, {bind = "valueLabel", when = {"outsideChoices"}, color = {223, 197, 143}}),
		layer("button", 15, 245, 246, 50, {choices = true}),
		layer("cursor", 15, 245, 246, 50, {choices = true, when = {"choiceSelected"}, blend = 2}),
		layer("choice", 138, 259, 220, 24, {choices = true, bind = "choiceLabel", categories = {1, 2, 3, 4, 5, 6, 7}, when = {"effective"}}),
		layer("choice", 138, 259, 220, 24, {choices = true, bind = "choiceLabel", categories = {1, 2, 3, 4, 5, 6, 7}, unless = {"effective"}, color = {176, 176, 176}}),
		-- Localized and user-configured IR labels need the regular text font.
		layer("scoreChoice", 138, 259, 220, 24, {choices = true, bind = "choiceLabel", categories = {8}, when = {"effective"}}),
		layer("scoreChoice", 138, 259, 220, 24, {choices = true, bind = "choiceLabel", categories = {8}, unless = {"effective"}, color = {176, 176, 176}}),
		layer("hit", 15, 245, 246, 50, {choices = true, action = "choose", when = {"choiceEditable"}}),
		layer("button", 15, 245, 246, 50, {when = {"numeric"}}),
		layer("choice", 138, 259, 220, 24, {bind = "valueLabel", when = {"numeric"}}),
	}
	menu.footer = {
		layer("footer", 9, 742, 1902, 182),
		layer("edge", 9, 742, 1902, 1, {alpha = 110}),
		layer("category", 24, 756, 1260, 30, {bind = "categoryLabel", color = {113, 233, 242}}),
		layer("value", 1894, 756, 520, 30, {bind = "valueLabel"}),
		layer("description", 24, 796, 1870, 32, {bind = "description"}),
		layer("auxiliary", 24, 836, 1870, 30, {bind = "auxiliary", color = {178, 202, 211}}),
		layer("reason", 24, 876, 1870, 30, {bind = "reason", color = {223, 197, 143}}),
	}
	parts.destination = {{id = menu.id, bmzDetailMenuOnly = true}}
	-- Keep auxiliary rows out of the pillarbox, preserving transparency inside the canvas.
	for _, x in ipairs({-1920, 1920}) do
		table.insert(menu.footer, {always = true, destination = {
			id = id("black"), dst = {{x = x, y = 0, w = 1920, h = 1080}}}})
	end
	return parts
end

return {parts = {}, load = load}
