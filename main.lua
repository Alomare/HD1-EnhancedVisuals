-- Enhanced Visuals: the render config and shaders in res/ do the drawing (tools/build.py). This script
-- turns their parts on and off through renderer settings, live, sets the ambient occlusion's strength and
-- the screen dust through the planet's shading, and keeps the live options' rows in the pause menu's Mods
-- page. Options built into the deployed files (sharpening, ambient light, the shadow options, render
-- scale) are set in Obsidian only.
local plan = obsidian.module("src/plan")
local api = obsidian.import("obsidian.api")

local IDS = { "dust", "sharpen", "ambient", "desert_ambient", "ao", "ao_light", "shadows", "shadow_distance",
	"soft_shadows", "render_scale", "detail" }
local options = {}
for _, id in ipairs(IDS) do options[id] = obsidian.settings.get(id) end

local compare = false
local sent = nil
-- The mission's planet type and time of day, for Desert ambient light; nil off a mission.
local place = nil

local function read_place()
	local mission = api and api.mission
	if not (mission and mission.params) then return nil end
	local ok, p = pcall(mission.params)
	if not ok or type(p) ~= "table" then return nil end
	return { environment = p.environment, time_of_day = p.time_of_day }
end

local function app()
	return rawget(_G, "Application")
end

local function send(all)
	local want = plan.of(options, compare, place)
	local change = plan.changes(not all and sent or nil, want)
	local a = app()
	local said = {}
	for name, value in pairs(change.renderer) do
		local ok, err = pcall(a.set_renderer_setting, name, value)
		said[#said + 1] = name .. "=" .. value .. (ok and "" or (" (" .. tostring(err) .. ")"))
	end
	if api and api.world and api.world.shading then
		for name, value in pairs(change.shading) do
			local ok, why
			if value then ok, why = api.world.shading(name, "scalar", value) else ok, why = api.world.shading(name, "scalar") end
			said[#said + 1] = name .. "=" .. tostring(value) .. ((ok or ok == nil) and "" or (" (" .. tostring(why) .. ")"))
		end
	end
	if #said > 0 then
		table.sort(said)
		obsidian.log("enhanced visuals: " .. table.concat(said, " "))
	end
	sent = want
end

local function set(id, value)
	options[id] = value
	send(false)
end

-- The rows of the options that apply at once, so they can change in game too.
if api and api.mod_settings and api.mod_settings.BINDS then
	local page = api.mod_settings.page("Enhanced Visuals")
	local words = obsidian.module("src/words")
	local function row(kind, id, default)
		local w = words[id]
		page[kind](page, id, { option = true, default = default, label = w.label, info = w.info, choices = w.choices,
			on_change = function(v) set(id, v) end })
	end
	row("toggle", "dust", false)
	row("toggle", "desert_ambient", false)
	row("choice", "ao", "strong")
	row("choice", "ao_light", "ambient")
	row("choice", "detail", "x2")
end

obsidian.keybind("compare", function()
	compare = not compare
	send(false)
	obsidian.toast(compare and "Enhanced Visuals Off" or "Enhanced Visuals On")
end)

send(true)

-- A new screen (the ship, a mission) sends everything again, in case the game set other values. The
-- mission's planet type and time of day are read about once a second, as the mission is built after the
-- screen changes.
local screen = nil
local tick = 0
local function same_place(a, b)
	if a == nil or b == nil then return a == b end
	return a.environment == b.environment and a.time_of_day == b.time_of_day
end
obsidian.on_frame(function()
	local ok, _, name = pcall(api.game.state)
	tick = tick + 1
	if ok and name ~= screen then
		screen = name
		place = read_place()
		tick = 0
		send(true)
	elseif tick >= 60 then
		tick = 0
		local now = read_place()
		if not same_place(now, place) then
			place = now
			send(false)
		end
	end
end)
