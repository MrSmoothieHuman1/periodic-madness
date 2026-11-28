---@class (partial) data.FluidPrototype
---@field type "fluid"
---The flag that indicates this fluid is voidable, and optionally a table of options regarding the void recipe
---@field auto_void? data.FluidPrototype.auto_void|true

---@class data.FluidPrototype.auto_void
---The emission multiplier of the void recipe
---@field emissions? double
---To hide it from the unused fields log. Should be automatically added
---@field ignored? true

---@param prototype data.FluidPrototype
local function make_voiding(prototype)
	local auto_void = prototype.auto_void
	if not auto_void then return end
	if auto_void == true then
		auto_void = {ignored = true}
	else
		auto_void.ignored = true
	end

	local icons = prototype.icons
	if icons then
		icons = util.copy(icons)
	else
		icons = {
			{icon = prototype.icon--[[@as data.FileName]], icon_size = prototype.icon_size}
		}
	end

	table.insert(icons, {
		icon = "__periodic-madness__/graphics/icons/nuh-uh-64.png",
		icon_size = 64,
        scale = 0.45,
	})

    local burnable_tooltip = {
        name = {"pm-tooltips.burnable-in"},
        value = {"pm-tooltips.burninator"},
    }
    if prototype.custom_tooltip_fields then
      table.insert(prototype.custom_tooltip_fields, burnable_tooltip)
    else
      prototype.custom_tooltip_fields = {burnable_tooltip}
    end

	data:extend{
		{
			type = "recipe",
			name = prototype.name.."-voiding",
			localised_name = {"recipe-name.-voiding", PM.locale_of(prototype)},
			icons = icons,
			subgroup = "pm-voiding",
			categories = {"pm-burnining"},
			emissions_multiplier = auto_void.emissions,
			energy_required = 3,
			hide_from_player_crafting = true,
			ingredients =
			{
				PM.ingredient(prototype.name, 25, prototype.type),
			},
			results = {}
		}
	}
end


-- for type in pairs(defines.prototypes.item) do
-- 	for name, prototype in pairs(data.raw[type] or {}) do
-- 		---@cast prototype data.ItemPrototype
-- 		make_voiding(prototype)
-- 	end
-- end

for name, prototype in pairs(data.raw["fluid"]) do
	make_voiding(prototype)
end