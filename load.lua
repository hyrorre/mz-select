local skin_name = "m-select"
local folder_name = "m_select"
local resolution = {w = 1920, h = 1080}

-- カスタマイズのファイル操作用
ADVANCED_PATH = "skin/" .. folder_name .. "/customize/advanced"

function append_all(list, t)
	if t then
		for i, v in pairs(t) do
			table.insert(list, v)
		end
	end
end

main_state = require("main_state")
event_util = require("event_util")
timer_util = require("timer_util")
sound = {}
		
function load_parts()

	local PROPERTY_OP = 899
	local OFFSET_ID = 59
	local CUSTOMEVENT_ID = 999
	local CUSTOMTIMER_ID = 9999

	function get_property_op()
		PROPERTY_OP = PROPERTY_OP + 1
		return PROPERTY_OP
	end
			
	function get_offset_id()
		OFFSET_ID = OFFSET_ID + 1
		return OFFSET_ID
	end
	
	function get_customEvent_id()
		CUSTOMEVENT_ID = CUSTOMEVENT_ID + 1
		return CUSTOMEVENT_ID
	end
	
	function get_customTimer_id()
		CUSTOMTIMER_ID = CUSTOMTIMER_ID + 1
		return CUSTOMTIMER_ID
	end

	local skin = {
		type = 5,
		name = skin_name .. "(lua)",
		author = "mnpy",
		w = resolution.w,
		h = resolution.h,
		fadeout = 500,
		scene = 3000,
		input = 500,
	}
	
	skin.property = {}
	
	skin.filepath = {}
	
	skin.offset = {}

	skin.source = {}
	
	skin.font = {}
	
	skin.image = {}
	
	skin.imageset = {}
	
	skin.value = {}
	
	skin.text = {}

	skin.panel = {}

	skin.songlist = {}
	skin.songlist.id = nil
	skin.songlist.center = nil
	skin.songlist.clickable = {}
	skin.songlist.listoff = {}
	skin.songlist.liston = {}
	skin.songlist.text = {}
	skin.songlist.level = {}
	skin.songlist.lamp = {}
	skin.songlist.playerlamp = {}
	skin.songlist.rivallamp = {}
	skin.songlist.trophy = {}
	skin.songlist.label = {}
	skin.songlist.graph = nil
	
	skin.graph = {}

	skin.judgegraph = {}
	
	skin.bpmgraph = {}
	
	skin.slider = {}
	
	skin.customEvents = {}
	
	skin.customTimers = {}

	skin.destination = {}
	local v1_entries = {}
	local v2_part
	
	do
		local f = io.open("skin/" .. folder_name .. "/customize/advanced/enable.txt", "r")
		local load_log = io.open("skin/" .. folder_name .. "/customize/advanced/load_log.txt", "w")
		for l in f:lines() do
			load_log:write(l)
			local path = "skin/" .. folder_name .. "/customize/advanced/" .. l
			if skin_config then
				local parts_status, parts = pcall(function() return dofile(path).load() end)
				if parts_status and parts then
					local is_v1 = false
					if parts.bmzDetailMenu then
						v2_part = parts
						skin.bmzDetailMenu = parts.bmzDetailMenu
					elseif parts.bmzDetailOptions == 1 and parts.bmzDetailOptionsNumbers == true then
						is_v1 = true
						skin.bmzDetailOptions = 1
						skin.bmzDetailOptionsNumbers = true
						skin.bmzDetailOptionsClose = parts.bmzDetailOptionsClose == true
					end
					append_all(skin.property, parts.property)
					if parts.bmzBattleInfo then skin.bmzBattleInfo = true end
					append_all(skin.filepath, parts.filepath)
					append_all(skin.offset, parts.offset)
					for _, field in ipairs({"source", "font", "image", "imageset", "value", "text",
							"panel", "slider", "graph", "judgegraph", "bpmgraph", "customEvents",
							"customTimers", "destination"}) do
						local entries = skin[field]
						local first = #entries + 1
						append_all(entries, parts[field])
						if is_v1 and first <= #entries then
							v1_entries[field] = v1_entries[field] or {}
							for index = first, #entries do v1_entries[field][index] = true end
						end
					end
					if parts.songlist then
						skin.songlist.id = parts.songlist.id
						skin.songlist.center = parts.songlist.center
						append_all(skin.songlist.clickable, parts.songlist.clickable)
						append_all(skin.songlist.listoff, parts.songlist.listoff)
						append_all(skin.songlist.liston, parts.songlist.liston)
						append_all(skin.songlist.text, parts.songlist.text)
						append_all(skin.songlist.level, parts.songlist.level)
						append_all(skin.songlist.lamp, parts.songlist.lamp)
						append_all(skin.songlist.playerlamp, parts.songlist.playerlamp)
						append_all(skin.songlist.rivallamp, parts.songlist.rivallamp)
						append_all(skin.songlist.trophy, parts.songlist.trophy)
						append_all(skin.songlist.label, parts.songlist.label)
						skin.songlist.graph = parts.songlist.graph
					end				
					load_log:write("...OK\n")
				else
					print("m-select error: " .. tostring(parts))
					load_log:write("...NG\n")
				end
			else
				local parts_status, parts = pcall(function() return dofile(path).parts end)
				if parts_status and parts then
					append_all(skin.property, parts.property)
					append_all(skin.filepath, parts.filepath)
					append_all(skin.offset, parts.offset)
					append_all(skin, parts)
					load_log:write("...OK\n")
				else
					print("m-select error: " .. tostring(parts))
					load_log:write("...NG\n")
				end
			end
		end
		f:close()
		load_log:close()
	end
	
	if v2_part then
		for field, indices in pairs(v1_entries) do
			local v2_ids = {}
			for _, entry in pairs(v2_part[field] or {}) do
				if entry.id ~= nil then v2_ids[tostring(entry.id)] = true end
			end
			local entries = {}
			for index, entry in ipairs(skin[field]) do
				if not (indices[index] and (field == "destination" or v2_ids[tostring(entry.id)])) then
					table.insert(entries, entry)
				end
			end
			skin[field] = entries
		end
	elseif skin.bmzDetailOptions == 1 then
		local destinations = {}
		for _, destination in ipairs(skin.destination) do
			if not destination.bmzLegacyAssist then
				table.insert(destinations, destination)
			end
		end
		skin.destination = destinations
	end
	if skin.bmzBattleInfo then
		-- Keep the top rival picker; replace only the three information bodies.
		local picker = {
			default_rivaldata_rivaldata_bg_select = true,
			default_rivaldata_rivaldata_bg_select_rect = true,
			default_rivaldata_rivalname = true,
			default_rivaldata_rivalselect = true,
		}
		for _, destination in ipairs(skin.destination) do
			local id = tostring(destination.id or "")
			if not picker[id] and (id:match("^default_ranking_") or
				id:match("^default_rivaldata_") or id:match("^default_irdata_")) then
				destination.op = destination.op or {}
				table.insert(destination.op, -20200)
			end
		end
	end
	if skin_config then sound = require("system.sound") end
		
	return skin
end

return {
	load_parts = load_parts
}
