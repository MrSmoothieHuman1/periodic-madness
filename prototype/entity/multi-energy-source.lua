local collision_mask_util = require("collision-mask-util")


---@class PlacementData
---@field entity_name data.EntityName
---@field position Vector
---@field direction defines.direction
---@field is_fluid? true
---@field is_linked_belt? true Every two linked belts will automatically be connected
---@field belt_type? BeltConnectionType
--- The inventory index of the proxy target. The specific entity is defined by `proxy_index`
---@field proxy_target? defines.inventory
--- **Default:** `n + 1`, the next placed entity
--- 
--- The nth index in the placement array that will be used as the proxy target
---@field proxy_index? uint
-- -@field is_hidden_surface? true

---@class PMCompoundEntityPlacementData
---@field [data.EntityName] PlacementData[]

--MARK: Initial Prototype Stuff
local pm_advanced_lab_inputs =
{
  "automation-science-pack",
  "logistic-science-pack",
  "pm-advanced-advanced-transition-metal-science-pack",
  "chemical-science-pack",
  "pm-post-transition-metal-science-pack",
  "pm-alkali-metal-science-pack",
  "pm-metalloid-science-pack",
  "pm-alkaline-earth-metal-science-pack",
  "pm-advanced-advanced-advanced-transition-metal-science-pack",
  "pm-noble-gas-science-pack",
  "pm-lanthanide-science-pack",
  "pm-actinide-science-pack",
  "production-science-pack",
  "utility-science-pack",
  "space-science-pack",
  "pm-experimental-research-data",
  "pm-agility-bio-module", 
  "pm-health-bio-module", 
  "pm-strength-bio-module"
}

---@type PMCompoundEntityPlacementData
local compount_placement_data = {}
	
---@type data.FluidPrototype
local fake_energy_fluid = {
	type = "fluid",
	name = "pm-fake-compound-energy-fluid",
	icons = {util.empty_icon()}, -- FIXME: Get a proper icon (and colors)
	base_color = {0.5, 0.5, 0.5},
	flow_color = {0.5, 0.5, 0.5},
	default_temperature = 1,
	max_temperature = 1e20,
	auto_barrel = false,
	heat_capacity = "1J",
}

---@return data.EntityPrototypeFlags
local function hidden_entity_flags()
	return {
		"placeable-player",
		"player-creation",
		"not-rotatable",
		"not-on-map",
		"not-deconstructable",
		"not-blueprintable",
		"not-in-made-in",
		"not-in-bonus-gui",
		"not-in-mined-by",
	}
end

data:extend{
	---@type data.ModData
	{
		type = "mod-data",
		name = "pm-compound-entity-placement",
		data_type = "PMCompoundEntityPlacementData",
		data = compount_placement_data,
	},
	---@type data.CustomEventPrototype
	{
		type = "custom-event",
		name = "pm_on_multi_energy_entity_created",
	},
	fake_energy_fluid,
	---@type data.ProxyContainerPrototype
	{
		type = "proxy-container",
		name = "pm-multi-energy-proxy",
		icons = {util.empty_icon()},
		hidden = true,
		flags = hidden_entity_flags(),
		selectable_in_game = false,
		collision_box = {{-0.4, -0.4}, {0.4, 0.4}},
	}
}

--MARK: Helper functions

---@param name string
---@param default_temperature float
---@return data.FluidName
local function make_initial_fluid(name, default_temperature)
	local new_fluid = util.copy(fake_energy_fluid)
	new_fluid.name = name
	new_fluid.localised_name = {"fluid-name.pm-initial-fake-compound-energy-fluid"}
	new_fluid.default_temperature = default_temperature
	new_fluid.hidden = true
	new_fluid.factoriopedia_alternative = fake_energy_fluid.name
	data:extend{new_fluid}
	return name
end

---@param name string
---@param base_belt_name data.TransportBeltName
---@param structure data.LoaderStructure?
local function make_loader(name, base_belt_name, structure)
	local base_belt = data.raw["transport-belt"][base_belt_name]

	data:extend{
		---@type data.Loader1x1Prototype
		{
			type = "loader-1x1",
			name = name,
			localised_name = {"entity-name.pm-compound-entity-loader", PM.locale_of(base_belt)},
			icon = base_belt.icon,
			icon_size = base_belt.icon_size,
			icons = base_belt.icons,
			hidden = true,
			flags = hidden_entity_flags(),
			selectable_in_game = false,
			filter_count = 0,
			collision_box = {{-0.4, -0.4}, {0.4, 0.4}},
			collision_mask = {layers={transport_belt = true}},
			container_distance = 0.0,
			animation_speed_coefficient = base_belt.animation_speed_coefficient,
			speed = base_belt.speed,
			belt_animation_set = base_belt.belt_animation_set,
			structure = structure
		},
	}

	return name
end

---@param filter data.FluidID?
---@param direction data.FluidFlowDirection
---@return data.FluidBox
local function make_fluidbox(filter, direction)
	---@type data.FluidBox
	return {
		volume = 5,
		filter = filter,
		production_type = direction,
		pipe_connections = {{
			flow_direction = direction,
			connection_type = "linked",
			linked_connection_id = direction == "input" and 1 or 2,
		}}
	}
end

---@generic T, K extends keyof T
---@param object T
---@param field K
---@param error_string? string The error if the fetched value is nil or false
---@return T[K]
---@overload fun(object:T,field:K,error_string:string):T[K]-nil -- Should also be -false but I don't know how to indicate both
local function get_custom_field(object, field, error_string)
	local value = object[field]
	object[field] = nil
	if error_string and not value then error(error_string, 2) end
	return value
end

--MARK: Placement

---@param entity SingleEnergySourceEntity
---@param placement_data PlacementData[]
local function add_placement(entity, placement_data)
	---@type data.CompoundEnergySource
	local energy_source = entity.energy_source
	---@type Vector
	local placement_position = {0,0}

	--MARK: Burner placement
	if energy_source.type == "burner" then
		---@cast energy_source data.CompoundBurnerEnergySource
		local loader_position = get_custom_field(energy_source, "loader_position",
			"Loader position must be defiend for burner energy source"
		)
		-- Loader needs the "in" direction, but to match fluidboxes we want to define it with the "out" direction
		local loader_direction = PM.rotate_direction(
			get_custom_field(energy_source, "loader_direction",
				"Loader rotation must be defined for burner energy source"
			),
			defines.direction.south
		)

		local loader_belt = get_custom_field(energy_source, "loader_belt",
			"Loader belt must be defined for burner energy source"
		)
		local loader_structure = get_custom_field(energy_source, "loader_structure")
		local loader = make_loader(entity.name.."-loader", loader_belt, loader_structure)

		placement_data[#placement_data + 1] = {
			entity_name = loader,
			position = loader_position,
			direction = loader_direction,
			belt_type = "input"
		}

		--MARK: Unloader
		if (energy_source.burnt_inventory_size or 0) > 0 then
			local unloader_position = get_custom_field(energy_source, "unloader_position",
				"Unloader position must be defined for burner energy source with a spent fuel slot"
			)
			local unloader_direction = get_custom_field(energy_source, "unloader_direction",
				"Unloader direction must be defined for burner energy source with a spent fuel slot"
			)
			local unloader_belt = get_custom_field(energy_source, "unloader_belt") or loader_belt
			local unloader_structure = get_custom_field(energy_source, "unloader_structure") or loader_structure
			local unloader
			-- yes yes, table comparisons. Blame the user for making different identical tables.
			if unloader_belt == loader_belt and unloader_structure == loader_structure then
				unloader = loader
			else
				unloader = make_loader(entity.name.."-unloader", 
					unloader_belt or loader_belt,
					unloader_structure or loader_structure
				)
			end


			placement_data[#placement_data + 1] = {
				entity_name = "pm-multi-energy-proxy",
				position = unloader_position,
				direction = unloader_direction,
				proxy_target = defines.inventory.burnt_result,
				proxy_index = #placement_data + 3
			}

			placement_data[#placement_data + 1] = {
				entity_name = unloader,
				position = unloader_position,
				direction = unloader_direction,
				belt_type = "output"
			}
		end

		-- Update entity
		entity.collision_box = {{-0.4, -0.4}, {0.4, 0.4}}
		entity.selection_box = {{-0.5, -0.5}, {0.5, 0.5}}
		entity.selection_priority = 65
		entity.selectable_in_game = true -- TODO: Remove the need for this by faking the UI :D
		placement_position = loader_position
	end


	placement_data[#placement_data + 1] = {
		entity_name = entity.name,
		is_fluid = true,
		position = placement_position,
		direction = defines.direction.north,
	}
end

---@type table<data.CompoundEnergySource["type"],fun(energy_source:data.CompoundEnergySource):data.LocalisedString>
local energy_type_name_lookup = {
	["electric"] = function()
		return {"pm-tooltips.electric-energy-use"}
	end,
	["heat"] = function()
		return {"pm-tooltips.heat-energy-use"}
	end,
	["burner"] = function(energy_source)
		---@cast energy_source data.CompoundBurnerEnergySource
		local burner_usage = energy_source.burner_usage or "fuel"
		return {"pm-tooltips.burner-use-"..burner_usage}
	end,
	["fluid"] = function(energy_source)
		---@cast energy_source data.CompoundFluidEnergySource
		---@type data.LocalisedString
		local generic
		if energy_source.burns_fluid then
			generic = {"pm-tooltips.burning-fluid-use"}
		else
			generic = {"pm-tooltips.fluid-use"}
		end

		if energy_source.fluid_box.filter then
			return {"?", 
				"pm-tooltips.fluid-use-"..energy_source.fluid_box.filter,
				generic
			}
		else
			return generic
		end
	end,
}

---@param energy_source data.CompoundEnergySource
---@return data.LocalisedString
local function get_energy_use_name(energy_source)
	return energy_type_name_lookup[energy_source.type](energy_source)
end

---@class data.CompoundElectricEnergySource : data.ElectricEnergySource
---@field usage_ratio number
---@class data.CompoundHeatEnergySource : data.HeatEnergySource
---@field usage_ratio number
---@class data.CompoundFluidEnergySource : data.FluidEnergySource
---@field usage_ratio number
---@class data.CompoundBurnerEnergySource : data.BurnerEnergySource
---@field usage_ratio number
---@field loader_position Vector
---@field loader_direction defines.direction
---@field loader_belt data.TransportBeltName
---@field loader_structure? data.LoaderStructure
--- Only loaded, and required, if the `burnt_inventory_size` is greater than 0
---@field unloader_position? Vector
--- Only loaded, and required, if the `burnt_inventory_size` is greater than 0
---@field unloader_direction? defines.direction
--- **Default:** `loader_belt`
--- 
--- Will reuse the loader prototype if the belt and structure is the same
---@field unloader_belt? data.TransportBeltName
--- **Default:** `loader_structure`
--- 
--- Will reuse the loader prototype if the belt and structure is the same
---@field unloader_structure? data.LoaderStructure

---@alias data.CompoundEnergySource
---| data.CompoundElectricEnergySource
---| data.CompoundBurnerEnergySource
---| data.CompoundHeatEnergySource
---| data.CompoundFluidEnergySource -- Not recommended


---@alias SingleEnergySourceEntity data.EntityWithOwnerPrototype & {energy_source:data.BaseEnergySource}
---@alias SingleEnergySourceEntityWithUsage data.EntityWithOwnerPrototype & {energy_source:data.BaseEnergySource, energy_usage:data.Energy, effect_receiver?:data.EffectReceiver}
---@alias MultiEnergySourced<T extends SingleEnergySourceEntityWithUsage> Omit<T,'energy_source'> & {energy_source:data.CompoundEnergySource[]}

---@generic T extends SingleEnergySourceEntityWithUsage
---@param proto MultiEnergySourced<T>
---@return T
local function multi_energy_source(proto)
	local energy_sources = proto.energy_source
	-- proto.energy_source = nil
	---@type T
	proto = proto
	---@cast proto.energy_source data.FluidEnergySource
	proto.energy_source = {
		type = "fluid",
		scale_fluid_usage = true,
		fluid_box = make_fluidbox(fake_energy_fluid.name, "input"),
		render_no_power_icon = false, -- Other energy sources should cover it
	}

	proto.created_effect = PM.script_trigger("pm_on_multi_energy_entity_created", proto.created_effect)

	if not (#energy_sources > 1) then
		error("You need to provde two or more energy sources if you want it to be MultiEnergySourced. Provided:\n"..serpent.block(energy_sources))
	end

	-- MARK: Energy use

	local total_energy_use = util.parse_energy(proto.energy_usage)
	if proto.effect_receiver then
		local consumption_limit = proto.effect_receiver.consumption_limits
		local highest_consumption = consumption_limit and consumption_limit.high or 1000
		total_energy_use = total_energy_use * highest_consumption
	end
	local ratio_total = 0.0
	for i = 1, #energy_sources do
		ratio_total = ratio_total + energy_sources[i].usage_ratio
	end

	local tooltip_index
	local tooltips = proto.custom_tooltip_fields
	if not tooltips then
		tooltips = {}
		proto.custom_tooltip_fields = tooltips
		tooltip_index = 0
	else
		tooltip_index = #tooltips
	end

	---@type data.Energy[]
	local energy_use = {}
	---@type float[]
	local target_temperature = {}
	for i = 1, #energy_sources do
		local ratio = energy_sources[i].usage_ratio / ratio_total
		energy_sources[i].usage_ratio = nil -- cleanup

		tooltip_index = tooltip_index + 1
		tooltips[tooltip_index] = {
			name = get_energy_use_name(energy_sources[i]),
			value = string.format("%.2f%%",ratio*100),
			order = 30+i,
		}

		energy_use[i] = (ratio * total_energy_use).."J"
		target_temperature[i] = (target_temperature[i-1] or 1) + (ratio * total_energy_use)
	end
	-- These are only for emmylua's sake
	assert(#energy_use > 1)
	assert(#target_temperature > 1)

	---@type PlacementData[]
	local placement_info = {}
	compount_placement_data[proto.name] = placement_info
	local fluid = make_initial_fluid(proto.name.."-initial-energy-fluid", target_temperature[1])

	--TODO: Autogenerate factoriopedia simulations to showcase multiple energy sources

	--MARK: Entity generation

	local associated_item
	if proto.minable then
		local minable_result = proto.minable.result
		if minable_result and minable_result == proto.name then
			associated_item = PM.get_prototype("item", minable_result)
		end
	end

	local subgroup = proto.subgroup or associated_item and associated_item.subgroup
	local order = proto.order or associated_item and associated_item.order

	---@type data.OffshorePumpPrototype
	local offshore_pump = {
		type = "offshore-pump",
		name = proto.name.."-energy-source-1",
		localised_name = {"entity-name.pm-multi-energy-source", PM.locale_of(proto), "1"},
		subgroup = subgroup,
		order = order and string.format("%s-%03d", order, 1),
		-- TODO: Do some icon manipulation to make a badge on the energy source entities
		icon = proto.icon,
		icon_size = proto.icon_size,
		icons = proto.icons,
		factoriopedia_simulation = proto.factoriopedia_simulation,
		--hidden = true,
		flags = hidden_entity_flags(),
		energy_source = energy_sources[1],
		energy_usage = energy_use[1],
		pumping_speed = 1,
		fluid_source_offset = {0,0},
		fluid_box = make_fluidbox(fluid, "output"),
		collision_mask = collision_mask_util.get_mask(proto),
		collision_box = proto.collision_box,
		selection_box = proto.collision_box,
		selectable_in_game = false,
	}
	add_placement(offshore_pump, placement_info)
	data:extend{offshore_pump}


	for i = 2, #energy_sources do
		---@type data.BoilerPrototype
		local boiler = {
			type = "boiler",
			name = proto.name.."-energy-source-"..i,
			localised_name = {"entity-name.pm-multi-energy-source", PM.locale_of(proto), tostring(i)},
			subgroup = subgroup,
			order = order and string.format("%s-%03d", order, i),
			-- TODO: Do some icon manipulation to make a badge on the energy source entities
			icon = proto.icon,
			icon_size = proto.icon_size,
			icons = proto.icons,
			factoriopedia_simulation = proto.factoriopedia_simulation,
			--hidden = true,
			flags = hidden_entity_flags(),
			burning_cooldown = 0,
			energy_consumption = energy_use[i]--[[@as data.Energy]],
			target_temperature = target_temperature[i],
			mode = "output-to-separate-pipe",
			fluid_box = make_fluidbox(nil, "input"),
			output_fluid_box = make_fluidbox(fake_energy_fluid.name, "output"),
			energy_source = energy_sources[i],
			collision_mask = collision_mask_util.get_mask(proto),
			collision_box = proto.collision_box,
			selectable_in_game = false,
			fire_flicker_enabled = true,
			fire_glow_flicker_enabled = true,
		}
		add_placement(boiler, placement_info)
		data:extend{boiler}
	end

	---@diagnostic disable-next-line: return-type-mismatch
	return proto
end

--MARK: Definitions

---@type MultiEnergySourced<data.AssemblingMachinePrototype>
local biggest_accelerator = {
	type = "assembling-machine",
	name = "pm-30-particle-accelerator",
	icon_size = 64,
	icon = "__periodic-madness__/graphics/icons/buildings/cryogenic-plant.png",
	minable = { mining_time = 1, result = "pm-cryogenic-plant" },
	flags = { "placeable-neutral", "placeable-player", "player-creation" },
	max_health = 1000,
	corpse = "assembling-machine-1-remnants",
	dying_explosion = "assembling-machine-1-explosion",
	collision_box = { { -14.9, -14.9 }, { 14.9, 14.9 } },
	selection_box = { { -15, -15 }, {15, 15} },
	map_color = {0.655, 0.655, 0.655},
	alert_icon_shift = util.by_pixel(0, -12),
	crafting_speed = 1,
	crafting_categories = { "ENOUGHISNEVER" },
	module_slots = 1,
	effect_receiver = {},
	allowed_effects = PM.all_effects(),
	icons_positioning =
	{
		{inventory_index = defines.inventory.crafter_modules, shift = {0, 1}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 8, scale = 0.35}
	},
	energy_usage = "2GW",
	energy_source =
	{
		---@type data.CompoundBurnerEnergySource
		{
			type = "burner",
			fuel_categories = {"pm-particle-accelerator-maintenance"},
			burner_usage = "pm-particle-accelerator-maintenance",
			fuel_inventory_size = 1,
			burnt_inventory_size = 1,
			initial_fuel_percent = 1,
			initial_fuel = "pm-particle-accelerator-section",
			light_flicker = nil,
			loader_position = {14.5, 13.5},
			loader_direction = defines.direction.east,
			loader_belt = "pm-high-density-transport-belt",
			loader_structure = nil, -- TODO: Integrate the loader into the entity
			unloader_position = {13.5, 14.5},
			unloader_direction = defines.direction.south,
			usage_ratio = 1,
		},
		---@type data.CompoundElectricEnergySource
		{
			type = "electric",
			usage_priority = "secondary-input",
			emissions_per_minute = {pollution = 1},
			usage_ratio = 1,
		},
	},
    fluid_boxes =
    {
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.east --[[@as int]], position = {3.5, 0.5}},
        },
      },
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="output", direction = defines.direction.east --[[@as int]], position = {3.5, -0.5}},
        },
      },
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.east --[[@as int]], position = {3.5, 1.5}},
        },
      },
    },
	graphics_set =
	{
		status_colors = pm_diode_status_colors(),
		animation =
		{
			layers =
			{
				{
					filename = "__periodic-madness__/graphics/entities/buildings/30-particle-accelerator/30-particle-accelerator.png",
					width = 1920,
					height = 1920,
					scale = 0.5
				},
			}
		},
	},
}
---@type MultiEnergySourced<data.AssemblingMachinePrototype>
local bigger_accelerator = {
	type = "assembling-machine",
	name = "pm-24-particle-accelerator",
	icon_size = 64,
	icon = "__periodic-madness__/graphics/icons/buildings/cryogenic-plant.png",
	minable = { mining_time = 1, result = "pm-cryogenic-plant" },
	flags = { "placeable-neutral", "placeable-player", "player-creation" },
	max_health = 1000,
	corpse = "assembling-machine-1-remnants",
	dying_explosion = "assembling-machine-1-explosion",
	collision_box = { { -11.9, -11.9 }, { 11.9, 11.9 } },
	selection_box = { { -12, -12 }, {12, 12} },
	map_color = {0.655, 0.655, 0.655},
	alert_icon_shift = util.by_pixel(0, -12),
	crafting_speed = 0.5,
	crafting_categories = { "ENOUGHISNEVER" },
	module_slots = 1,
	allowed_effects = PM.all_effects(),
    effect_reciever = {},
	icons_positioning =
	{
		{inventory_index = defines.inventory.crafter_modules, shift = {0, 1}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 8, scale = 0.35}
	},
	energy_usage = "1GW",
	energy_source =
	{
		---@type data.CompoundBurnerEnergySource
		{
			type = "burner",
			fuel_categories = {"pm-particle-accelerator-maintenance"},
			burner_usage = "pm-particle-accelerator-maintenance",
			fuel_inventory_size = 1,
			initial_fuel_percent = 1,
			initial_fuel = "pm-particle-accelerator-section",
			light_flicker = nil,
			loader_position = {14.5, 0},
			loader_direction = defines.direction.east,
			loader_belt = "pm-high-density-transport-belt",
			loader_structure = nil, -- TODO: Integrate the loader into the entity
			usage_ratio = 1,
		},
		---@type data.CompoundElectricEnergySource
		{
			type = "electric",
			usage_priority = "secondary-input",
			emissions_per_minute = {pollution = 1},
			usage_ratio = 1,
		},
	},
    fluid_boxes =
    {
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.east --[[@as int]], position = {3.5, 0.5}},
        },
      },
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="output", direction = defines.direction.east --[[@as int]], position = {3.5, -0.5}},
        },
      },
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.east --[[@as int]], position = {3.5, 1.5}},
        },
      },
    },
	graphics_set =
	{
		status_colors = pm_diode_status_colors(),
		animation =
		{
			layers =
			{
				{
					filename = "__periodic-madness__/graphics/entities/buildings/30-particle-accelerator/30-particle-accelerator.png",
					width = 1920,
					height = 1920,
					scale = 0.5 / 1.25
				},
			}
		},
	},
}
---@type MultiEnergySourced<data.AssemblingMachinePrototype>
local big_accelerator = {
	type = "assembling-machine",
	name = "pm-12-particle-accelerator",
	icon_size = 64,
	icon = "__periodic-madness__/graphics/icons/buildings/cryogenic-plant.png",
	minable = { mining_time = 1, result = "pm-cryogenic-plant" },
	flags = { "placeable-neutral", "placeable-player", "player-creation" },
	max_health = 1000,
	corpse = "assembling-machine-1-remnants",
	dying_explosion = "assembling-machine-1-explosion",
	collision_box = { { -5.9, -5.9 }, { 5.9, 5.9 } },
	selection_box = { { -6, -6 }, {6, 6} },
	map_color = {0.655, 0.655, 0.655},
	alert_icon_shift = util.by_pixel(0, -12),
	crafting_speed = 0.25,
	crafting_categories = { "ENOUGHISNEVER" },
	module_slots = 0,
	allowed_effects = PM.all_effects(),
    effect_reciever = {},
	icons_positioning =
	{
		{inventory_index = defines.inventory.crafter_modules, shift = {0, 1}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 8, scale = 0.35}
	},
	energy_usage = "500MW",
	energy_source =
	{
		---@type data.CompoundBurnerEnergySource
		{
			type = "burner",
			fuel_categories = {"pm-particle-accelerator-maintenance"},
			burner_usage = "pm-particle-accelerator-maintenance",
			fuel_inventory_size = 1,
			initial_fuel_percent = 1,
			initial_fuel = "pm-particle-accelerator-section",
			light_flicker = nil,
			loader_position = {14.5, 0},
			loader_direction = defines.direction.east,
			loader_belt = "pm-high-density-transport-belt",
			loader_structure = nil, -- TODO: Integrate the loader into the entity
			usage_ratio = 1,
		},
		---@type data.CompoundElectricEnergySource
		{
			type = "electric",
			usage_priority = "secondary-input",
			emissions_per_minute = {pollution = 1},
			usage_ratio = 1,
		},
	},
    fluid_boxes =
    {
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.east --[[@as int]], position = {3.5, 0.5}},
        },
      },
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="output", direction = defines.direction.east --[[@as int]], position = {3.5, -0.5}},
        },
      },
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.east --[[@as int]], position = {3.5, 1.5}},
        },
      },
    },
	graphics_set =
	{
		status_colors = pm_diode_status_colors(),
		animation =
		{
			layers =
			{
				{
					filename = "__periodic-madness__/graphics/entities/buildings/30-particle-accelerator/30-particle-accelerator.png",
					width = 1920,
					height = 1920,
					scale = 0.5 / 2.5
				},
			}
		},
	},
}
---@type MultiEnergySourced<data.AssemblingMachinePrototype>
local small_accelerator = {
	type = "assembling-machine",
	name = "pm-8-particle-accelerator",
	icon_size = 64,
	icon = "__periodic-madness__/graphics/icons/buildings/cryogenic-plant.png",
	minable = { mining_time = 1, result = "pm-cryogenic-plant" },
	flags = { "placeable-neutral", "placeable-player", "player-creation" },
	max_health = 1000,
	corpse = "assembling-machine-1-remnants",
	dying_explosion = "assembling-machine-1-explosion",
	collision_box = { { -3.9, -3.9 }, { 3.9, 3.9 } },
	selection_box = { { -4, -4 }, {4, 4} },
	map_color = {0.655, 0.655, 0.655},
	alert_icon_shift = util.by_pixel(0, -12),
	crafting_speed = 0.125,
	crafting_categories = { "ENOUGHISNEVER" },
	module_slots = 0,
	allowed_effects = PM.all_effects(),
    effect_reciever = {},
	icons_positioning =
	{
		{inventory_index = defines.inventory.crafter_modules, shift = {0, 1}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 8, scale = 0.35}
	},
	energy_usage = "250MW",
	energy_source =
	{
		---@type data.CompoundBurnerEnergySource
		{
			type = "burner",
			fuel_categories = {"pm-particle-accelerator-maintenance"},
			burner_usage = "pm-particle-accelerator-maintenance",
			fuel_inventory_size = 1,
			initial_fuel_percent = 1,
			initial_fuel = "pm-particle-accelerator-section",
			light_flicker = nil,
			loader_position = {14.5, 0},
			loader_direction = defines.direction.east,
			loader_belt = "pm-high-density-transport-belt",
			loader_structure = nil, -- TODO: Integrate the loader into the entity
			usage_ratio = 1,
		},
		---@type data.CompoundElectricEnergySource
		{
			type = "electric",
			usage_priority = "secondary-input",
			emissions_per_minute = {pollution = 1},
			usage_ratio = 1,
		},
	},
    fluid_boxes =
    {
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.east --[[@as int]], position = {3.5, 0.5}},
        },
      },
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="output", direction = defines.direction.east --[[@as int]], position = {3.5, -0.5}},
        },
      },
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.east --[[@as int]], position = {3.5, 1.5}},
        },
      },
    },
	graphics_set =
	{
		status_colors = pm_diode_status_colors(),
		animation =
		{
			layers =
			{
				{
					filename = "__periodic-madness__/graphics/entities/buildings/30-particle-accelerator/30-particle-accelerator.png",
					width = 1920,
					height = 1920,
					scale = 0.5 / 3.75
				},
			}
		},
	},
}


---@type MultiEnergySourced<data.LabPrototype>
local betterer_lab =
{
    type = "lab",
    name = "pm-research-supercluster",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/research-supercluster.png",
    flags = { "placeable-neutral", "placeable-player", "player-creation" },
    minable = { mining_time = 0.75, result = "pm-research-supercluster" },
    collision_box = { { -2.9, -2.9 }, { 2.9, 2.9 } },
    selection_box = { { -3, -3 }, { 3, 3 } },
    map_color = {45, 76, 198},
    max_health = 2000,
    module_slots = 4,
    effect_receiver = {}, --needed to make modules not break the consumption
    fast_replaceable_group = "pm-advanced-labs",
    energy_source =
    {
		---@type data.CompoundBurnerEnergySource
		{
			type = "burner",
			fuel_categories = {"pm-research-supercluster"},
			burner_usage = "pm-research-supercluster",
			fuel_inventory_size = 1,
			initial_fuel_percent = 1,
			initial_fuel = nil,
			light_flicker =
			{
					color = {0, 0, 0}
			},
			loader_position = {-3, 0},
			loader_direction = defines.direction.west,
			loader_belt = "pm-high-density-transport-belt",
			loader_structure = nil,
			usage_ratio = 1,
		},
		---@type data.CompoundElectricEnergySource
        {
          type = "electric",
          usage_priority = "secondary-input",
          usage_ratio = 1
        },
    },
    energy_usage = "2.16MW",
    researching_speed = 2,
    allowed_module_categories = {"speed", "productivity", "efficiency"},
    inputs = pm_advanced_lab_inputs,
    icons_positioning =
    {
      {inventory_index = defines.inventory.lab_modules, shift = {0, 1}, scale = 0.45},
      {inventory_index = defines.inventory.lab_input, shift = {0, -0.5}, max_icons_per_row = 6, separation_multiplier = 0.9, scale = 0.45}
    },
    on_animation =
    {
      layers =
      {
        {
          filename = "__periodic-madness__/graphics/entities/buildings/research-supercluster/research-supercluster-on-base.png",
          width = 384,
          height = 416,
          animation_speed = 0.4,
          line_length = 1,
          repeat_count = 64,
          shift = util.by_pixel(0, -12),
          scale = 0.5,
        },
        {
          filename = "__periodic-madness__/graphics/entities/buildings/research-supercluster/research-supercluster-on-lights.png",
          width = 384,
          height = 416,
          animation_speed = 0.4,
          line_length = 8,
          frame_count = 64,
          shift = util.by_pixel(0, -12),
          draw_as_glow = true,
          scale = 0.5,
        },
        {
          filename = "__periodic-madness__/graphics/entities/buildings/research-supercluster/research-supercluster-on-fans.png",
          width = 384,
          height = 416,
          animation_speed = 0.4,
          line_length = 8,
          frame_count = 64,
          shift = util.by_pixel(0, -12),
          draw_as_glow = true,
          scale = 0.5,
        },
      }
    },
    off_animation =
    {
      layers =
      {
        {
          filename = "__periodic-madness__/graphics/entities/buildings/research-supercluster/research-supercluster-off.png",
          width = 384,
          height = 416,
          shift = util.by_pixel(0, -12),
          scale = 0.5,
        },
      }
    }
  }
---@type MultiEnergySourced<data.AssemblingMachinePrototype>
local industrial_nuclear_reactor =
{
    type = "assembling-machine",
    name = "pm-industrial-nuclear-reactor",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/research-supercluster.png",
    flags = { "placeable-neutral", "placeable-player", "player-creation" },
    minable = { mining_time = 0.75, result = "pm-industrial-nuclear-reactor" },
    collision_box = { { -2.4, -2.4 }, { 2.4, 2.4 } },
    selection_box = { { -2.5, -2.5 }, { 2.5, 2.5 } },
    max_health = 1500,
    module_slots = 4,
    energy_source =
    {
		---@type data.CompoundBurnerEnergySource
		{
			type = "burner",
			fuel_categories = {"pm-mixed-oxide-fuel"},
			burner_usage = "pm-research-supercluster",
			fuel_inventory_size = 1,
			initial_fuel_percent = 1,
			initial_fuel = nil,
			light_flicker =
			{
				color = {0, 0, 0}
			},
			loader_position = {-3, 0},
			loader_direction = defines.direction.west,
			loader_belt = "pm-high-density-transport-belt",
			loader_structure = nil,
			usage_ratio = 1,
		},
		---@type data.CompoundFluidEnergySource
        {
          type = "fluid",
          effectivity = 1,
          burns_fluid = true,
          fluid_usage_per_tick = 0.5 / 60,
          usage_ratio = 1,
          fluid_box =
          {
            production_type = "input",
            pipe_covers = pipecoverspictures(),
            volume = 50,
            filter = "pm-liquid-hydrogen",
            pipe_connections = 
            {
                { flow_direction="input-output", direction = defines.direction.north, position = {0, -2} },
                { flow_direction="input-output", direction = defines.direction.south, position = {0, 2} },
            },
          },
        },
    },
    energy_usage = "250MW",
    crafting_speed = 1.5,
    crafting_categories = {"pm-industrial-nuclear-reactoring"},
    effect_receiver = {base_effect = {productivity = 0.25}},
    allowed_effects = PM.all_effects(),
    allowed_module_categories = {"speed", "productivity", "efficiency"},
	graphics_set =
	{
		status_colors = pm_diode_status_colors(),
		animation =
		{
            north = 
            {
			    layers =
			    {
			    	{
			    		filename = "__periodic-madness__/graphics/entities/buildings/industrial-nuclear-reactor/industrial-nuclear-reactor-north-south.png",
			    		width = 320,
			    		height = 320,
			    		scale = 0.5
			    	},
			    }
            },
            south = 
            {
			    layers =
			    {
			    	{
			    		filename = "__periodic-madness__/graphics/entities/buildings/industrial-nuclear-reactor/industrial-nuclear-reactor-north-south.png",
			    		width = 320,
			    		height = 320,
			    		scale = 0.5
			    	},
			    }
            },
            east = 
            {
			    layers =
			    {
			    	{
			    		filename = "__periodic-madness__/graphics/entities/buildings/industrial-nuclear-reactor/industrial-nuclear-reactor-north-south.png",
			    		width = 320,
			    		height = 320,
			    		scale = 0.5
			    	},
			    }
            },
            west = 
            {
			    layers =
			    {
			    	{
			    		filename = "__periodic-madness__/graphics/entities/buildings/industrial-nuclear-reactor/industrial-nuclear-reactor-north-south.png",
			    		width = 320,
			    		height = 320,
			    		scale = 0.5
			    	},
			    }
            },
		},
	},
    fluid_boxes =
    {
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.east --[[@as int]], position = {2, 1}},
        },
      },
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="output", direction = defines.direction.east --[[@as int]], position = {2, -1}},
        },
      },
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="output", direction = defines.direction.west --[[@as int]], position = {-2, 1}},
        },
      },
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 500,
        pipe_connections =
        {
          {flow_direction="input", direction = defines.direction.west --[[@as int]], position = {-2, -1}},
        },
      },
    }
  }

data:extend{
	multi_energy_source(biggest_accelerator), -- I don't know how to type a table literal parameter for this function call.
	multi_energy_source(bigger_accelerator),
	multi_energy_source(big_accelerator),
	multi_energy_source(small_accelerator),
    multi_energy_source(betterer_lab),
    multi_energy_source(industrial_nuclear_reactor)
}