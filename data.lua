--THIS IS HOW YOU SPELL PERIODIC = periodic
--since i have to write rules for myself, since im a bit of an idiot, some rules:
--2 chunks of an ore = 1 "pure" ore
PM = require("pennyisms.library")--[[@as Pennyisms]]

--require("space-age-load")

require("prototype.item")
require("prototype.fluids")
require("prototype.items.circuits")
require("prototype.items.buildings")
require("prototype.items.plates")
require("prototype.items.ores")
require("prototype.items.batteries")
require("prototype.items.plastic")
require("prototype.items.multimetalitems")
require("prototype.items.fuel")
require("prototype.items.science")
require("prototype.items.ammo")
require("prototype.items.modules")
require("prototype.items.weapons")

require("prototype.technology.technologies")
require("prototype.technology.alttechnologies")
require("prototype.technology.vanillatechnologies")
require("prototype.technology.biomodule-technologies")
require("prototype.technology.bonustechnologies")

require("prototype.recipe")
require("prototype.recipes.machinerecipes")
require("prototype.recipes.altrecipes")
require("prototype.recipes.vanillarecipes")
require("prototype.recipes.platerecipes")
require("prototype.recipes.byproductrecipes")
require("prototype.recipes.oilrecipes")
require("prototype.recipes.batteriesrecipes")
require("prototype.recipes.multimetalrrecipes")
require("prototype.recipes.sciencerecipes")
require("prototype.recipes.rocketrecipes")

require("prototype.recipes.building-recipes.electrolysisrecipes")
require("prototype.recipes.building-recipes.atmo-condenserrecipes")
require("prototype.recipes.building-recipes.inatorrecipes")
require("prototype.recipes.building-recipes.evaporationrecipes")
require("prototype.recipes.biologicalrecipes")
require("prototype.recipes.building-recipes.crystallisationrecipes")
require("prototype.recipes.building-recipes.boilerrecipes")
require("prototype.recipes.building-recipes.coolingplantrecipes")

require("prototype.elements.042-molybdenum")
require("prototype.elements.047-silver")
require("prototype.elements.079-gold")
require("prototype.elements.022-titanium")
require("prototype.elements.074-tungsten")
require("prototype.elements.050-tin")
require("prototype.elements.080-mercury")
require("prototype.elements.020-calcium")
require("prototype.elements.026-iron")
require("prototype.elements.029-copper")
require("prototype.elements.030-zinc")
require("prototype.elements.028-nickel")
require("prototype.elements.025-manganese")
require("prototype.elements.023-vanadium")
require("prototype.elements.048-cadnium")
require("prototype.elements.046-palladium")
require("prototype.elements.024-chrominum")
require("prototype.elements.013-aluminium")
require("prototype.elements.015-phosphorus")
require("prototype.elements.009-flourine")
require("prototype.elements.082-lead")
require("prototype.elements.031-gallium")
require("prototype.elements.081-thallium")
require("prototype.elements.083-bismuth")
require("prototype.elements.049-indium")
require("prototype.elements.040-zirconium")
require("prototype.elements.084-polonium")
require("prototype.elements.078-platinum")
require("prototype.elements.027-cobalt")
require("prototype.elements.011-sodium")
require("prototype.elements.003-lithium")
require("prototype.elements.019-potassium")
require("prototype.elements.055-caesium")
require("prototype.elements.035-bromine")
require("prototype.elements.017-chlorine")
require("prototype.elements.016-sulfur")
require("prototype.elements.037-rubidium")
require("prototype.elements.053-iodine")
require("prototype.elements.087-francium")
require("prototype.elements.005-boron")
require("prototype.elements.039-yttrium")
require("prototype.elements.052-tellurium")
require("prototype.elements.051-antimony")
require("prototype.elements.033-arsenic")
require("prototype.elements.032-germanium")
require("prototype.elements.006-carbon")
require("prototype.elements.007-nitrogen")
require("prototype.elements.008-oxygen")
require("prototype.elements.002-helium")
require("prototype.elements.018-argon")
require("prototype.elements.092-uranium")
require("prototype.elements.014-silicon")
require("prototype.elements.085-astatine")
require("prototype.elements.012-magnesium")
require("prototype.elements.056-barium")
require("prototype.elements.004-beryllium")
require("prototype.elements.038-strontium")
require("prototype.elements.088-radium")
require("prototype.elements.076-osmium")
require("prototype.elements.077-iridium")
require("prototype.elements.073-tantalum")
require("prototype.elements.034-selenium")
require("prototype.elements.041-niobium")
require("prototype.elements.044-ruthenium")
require("prototype.elements.075-rhenium")
require("prototype.elements.105-dubnium")
require("prototype.elements.043-technectium")
require("prototype.elements.045-rhodium")
require("prototype.elements.072-hafnium")
require("prototype.elements.010-neon")
require("prototype.elements.036-krypton")
require("prototype.elements.054-xenon")
require("prototype.elements.086-radon")
require("prototype.elements.090-thorium")
require("prototype.elements.058-cerium")
require("prototype.elements.059-praseodymium")
require("prototype.elements.060-neodymium")
require("prototype.elements.061-promethium")
require("prototype.elements.062-samarium")
require("prototype.elements.063-europium")
require("prototype.elements.064-gadolinium")
require("prototype.elements.065-terbium")
require("prototype.elements.021-scandium")
require("prototype.elements.066-dysprosium")
require("prototype.elements.067-holmium")
require("prototype.elements.068-erbium")
require("prototype.elements.069-thulium")
require("prototype.elements.070-ytterbium")
require("prototype.elements.071-lutetium")
require("prototype.elements.001-hydrogen")
require("prototype.elements.091-protactinium")
require("prototype.elements.089-actinium")
require("prototype.elements.106-seaborgium")
require("prototype.elements.107-bohrium")
require("prototype.elements.108-hassium")
require("prototype.elements.109-meitnerium")
require("prototype.elements.110-darmstadium")
require("prototype.elements.111-roetgenium")
require("prototype.elements.112-copernicium")
require("prototype.elements.113-nihonium")
require("prototype.elements.114-flevorium")
require("prototype.elements.115-moscovium")
require("prototype.elements.116-livermorium")
require("prototype.elements.117-tennessine")
require("prototype.elements.118-oganesson")
require("prototype.elements.094-plutonium")
require("prototype.elements.093-neptunium")
require("prototype.elements.095-americium")

require("prototype.entity")
require("prototype.entity.reactors") -- I hope someday that the entity file will be organized into different files
require("prototype.entity.heat-pipes")
require("prototype.entity.beacons")
require("prototype.entity.logistics") --contains all belts, undergrounds, splitters
require("prototype.entity.inserters")
require("prototype.entity.pipes")
require("prototype.entity.spidertrons")
require("prototype.entity.roboports")
require("prototype.entity.projectiles")
require("prototype.entity.stickers")
require("prototype.entity.enemies")
require("prototype.entity.pollution-limits")
require("prototype.entity.heat-exchangers")
require("prototype.entity.mining-drills")
require('prototype.entity.multi-energy-source')
require('prototype.entity.solar-collection')
require("prototype.entity.trains")
require("prototype.entity.accumulators")

require("prototype.achievements")
require("prototype.robots")
require("prototype.itemgroups")
require("prototype.equipment")
require("prototype.equipment-grid")
require("prototype.virtual-signals")
require("prototype.remnants")
require("prototype.burnerusage")
require("prototype.damagetypes")
require("prototype.collision-layer")
require("prototype.surfaceproperty")


require("compatibility.icon-badges")
require("compatibility.DLC.quality")
require("compatibility.DLC.elevated-rails")
require("compatibility.DLC.belt-stacking")
require("compatibility.black-silicon-seas")
require("compatibility.DiscoScience")


local resource_autoplace = require('resource-autoplace');
local tile_sounds = require("__base__.prototypes.tile.tile-sounds")
data:extend({
	{
    type = "autoplace-control",
    category = "resource",
    name = "pm-transition-metals",
    localised_name = {"","[entity=pm-transition-metals] ", {"entity-name.pm-transition-metals"}},
    richness = true,
    order = "g"
	},
	{
    type = "resource",
    icon_size = 64,
    name = "pm-transition-metals",
    icon = "__periodic-madness__/graphics/icons/ores/transition-metals-icon.png",
    flags = {"placeable-neutral"},
    order = "c",
    map_color = {r=0.87, g=0.667, b=0.137},
    minable =
    {
      hardness = 1,
      mining_particle = "copper-ore-particle",
      mining_time = 1,
      result = "pm-transition-metals-ore"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-transition-metals",
      order = "b-z",
      base_density = 7,
      base_spots_per_km2 = 1,
      has_starting_area_placement = true,
      regular_rq_factor_multiplier = 1.2,
      starting_rq_factor_multiplier = 1.7,
      additional_richness = 1500
    },
    stage_counts = {1000000, 40000, 24000, 20000, 12000, 10000, 7000, 3000},
    stages =
    {
      sheet =
      {
        filename = "__periodic-madness__/graphics/entities/ores/transition-metals-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
  },
  {
    type = "autoplace-control",
    category = "resource",
    name = "pm-post-transition-metals",
    localised_name = {"","[entity=pm-post-transition-metals] ", {"entity-name.pm-post-transition-metals"}},
    richness = true,
    order = "h"
	}--[[@as data.AutoplaceControl]],
	{
    type = "resource",
    icon_size = 64,
    name = "pm-post-transition-metals",
    icon = "__periodic-madness__/graphics/icons/ores/post-transition-metals-icon.png",
    flags = {"placeable-neutral"},
    order= "c",
    map_color = {r=0.5, g=0.84, b=1},
    minable =
    {
      hardness = 1,
      mining_particle = "copper-ore-particle",
      mining_time = 1,
      result = "pm-post-transition-metals-ore"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},

    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-post-transition-metals",
      order = "c",
      base_density = 12,
      base_spots_per_km2 = 1,
      regular_rq_factor_multiplier = 1.2,
      starting_rq_factor_multiplier = 1.7,
      has_starting_area_placement = false,
      additional_richness = 1500
    },

    stage_counts = {1000000, 40000, 24000, 20000, 12000, 10000, 7000, 3000},

    stages =
    {
      sheet =
      {
        filename = "__periodic-madness__/graphics/entities/ores/post-transition-metals-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
  }--[[@as data.ResourceEntityPrototype]],
  {
    type = "autoplace-control",
    category = "resource",
    name = "pm-alkali-metals",
    localised_name = {"","[entity=pm-alkali-metals] ", {"entity-name.pm-alkali-metals"}},
    richness = true,
    order = "i"
	}--[[@as data.AutoplaceControl]],
	{
    type = "resource",
    icon_size = 64,
    name = "pm-alkali-metals",
    icon = "__periodic-madness__/graphics/icons/ores/alkali-metals-icon.png",
    flags = {"placeable-neutral"},
    order = "c",
    map_color = {r=0.098, g=0.35, b=0.82},
    minable =
    {
      hardness = 1,
      mining_particle = "iron-ore-particle",
      mining_time = 1,
      result = "pm-alkali-metals-ore"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},

    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-alkali-metals",
      order = "c",
      base_density = 12,
      base_spots_per_km2 = 1,
      regular_rq_factor_multiplier = 1.2,
      starting_rq_factor_multiplier = 1.6,
      has_starting_area_placement = false,
      additional_richness = 1500
    },

    stage_counts = {80000, 40000, 26000, 17000, 15200, 12000, 6500, 1000},
    stages =
    {
      sheet =
      {
        filename = "__periodic-madness__/graphics/entities/ores/alkali-metals-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
  }--[[@as data.ResourceEntityPrototype]],
  {
    type = "autoplace-control",
    category = "resource",
    name = "pm-metalloids",
    localised_name = {"","[entity=pm-metalloids] ", {"entity-name.pm-metalloids"}},
    richness = true,
    order = "j"
	}--[[@as data.AutoplaceControl]],
	{
    type = "resource",
    icon_size = 64,
    name = "pm-metalloids",
    icon = "__periodic-madness__/graphics/icons/ores/metalloid-ore-icon.png",
    flags = {"placeable-neutral"},
    order = "c",
    map_color = {r=0.29, g=0, b=0.671},
    minable =
    {
      hardness = 1,
      mining_particle = "iron-ore-particle",
      mining_time = 1,
      result = "pm-metalloid-ore"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},

    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-metalloids",
      order = "c",
      base_density = 12,
      base_spots_per_km2 = 1,
      regular_rq_factor_multiplier = 1.2,
      starting_rq_factor_multiplier = 1.2,
      has_starting_area_placement = false,
      additional_richness = 1500
    },

    stage_counts = {80000, 40000, 26000, 17000, 15200, 12000, 6500, 1000},
    stages =
    {
      sheet =
      {
        filename = "__periodic-madness__/graphics/entities/ores/metalloid-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
  }--[[@as data.ResourceEntityPrototype]],
  {
    type = "autoplace-control",
    category = "resource",
    name = "pm-alkaline-earth-metals",
    localised_name = {"","[entity=pm-alkaline-earth-metals] ", {"entity-name.pm-alkaline-earth-metals"}},
    richness = true,
    order = "k"
	}--[[@as data.AutoplaceControl]],
	{
    type = "resource",
    icon_size = 64,
    name = "pm-alkaline-earth-metals",
    icon = "__periodic-madness__/graphics/icons/ores/alkaline-earth-metal-icon.png",
    flags = {"placeable-neutral"},
    order = "c",
    map_color = {0.925, 0.412, 0.941},
    minable =
    {
      hardness = 1,
      mining_particle = "iron-ore-particle",
      mining_time = 1,
      result = "pm-alkaline-earth-metals-ore"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-alkaline-earth-metals",
      order = "c",
      base_density = 12,
      base_spots_per_km2 = 1,
      regular_rq_factor_multiplier = 1.2,
      starting_rq_factor_multiplier = 1.2,
      has_starting_area_placement = false,
      additional_richness = 1500
    },
    stage_counts = {60000, 40000, 26000, 17000, 15200, 12000, 3500, 1000},
    stages =
    {
      sheet =
      {
        filename = "__periodic-madness__/graphics/entities/ores/alkaline-earth-metal-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
  }--[[@as data.ResourceEntityPrototype]],

--nickel ore

  {
    type = "autoplace-control",
    category = "resource",
    name = "pm-nickel-chunks",
    localised_name = {"", "[entity=pm-nickel-chunks] ", {"entity-name.pm-nickel-chunks"}},
    richness = true,
    order = "a-b-a"
	}--[[@as data.AutoplaceControl]],
	{
    type = "resource",
    icon_size = 64,
    name = "pm-nickel-chunks",
    icon = "__periodic-madness__/graphics/icons/ores/nickel-chunks.png",
    flags = {"placeable-neutral"},
    order = "b",
    map_color = {r=0.70, g=0.70, b=0.80},
    minable =
    {
      hardness = 1,
      mining_particle = "iron-ore-particle",
      mining_time = 1,
      result = "pm-nickel-chunk"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-nickel-chunks",
      order = "b",
      base_density = 8,
      base_spots_per_km2 = 3,
      has_starting_area_placement = true,
      regular_rq_factor_multiplier = 1.3,
      starting_rq_factor_multiplier = 1.1,
    },
    stage_counts = {15000, 10000, 5500, 3000, 1300, 400, 200, 100},
    stages =
    {
      sheet =
      {
        filename = "__periodic-madness__/graphics/entities/ores/nickel-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
  }--[[@as data.ResourceEntityPrototype]],
  {
    type = "autoplace-control",
    category = "resource",
    name = "pm-lanthanum-ore",
    localised_name = {"","[entity=pm-lanthanum-ore] ", {"entity-name.pm-lanthanum-ore"}},
    richness = true,
    order = "h"
	}--[[@as data.AutoplaceControl]],
	{
    type = "resource",
    icon_size = 64,
    name = "pm-lanthanum-ore",
    icon = "__periodic-madness__/graphics/icons/ores/lanthanum-ore.png",
    flags = {"placeable-neutral"},
    order= "c",
    map_color = {r=0.95, g=0.95, b=0.95},
    minable =
    {
      hardness = 1,
      mining_particle = "copper-ore-particle",
      mining_time = 2,
      fluid_amount = 25,
      required_fluid = "pm-drilling-fluid",
      result = "pm-lanthanum-ore"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},

    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-lanthanum-ore",
      order = "c",
      base_density = 12,
      base_spots_per_km2 = 1,
      regular_rq_factor_multiplier = 1.2,
      starting_rq_factor_multiplier = 1.7,
      has_starting_area_placement = false,
      additional_richness = 1500
    },

    stage_counts = {1000000, 40000, 24000, 20000, 12000, 10000, 7000, 3000},

    stages =
    {
      sheet =
      {
        filename = "__periodic-madness__/graphics/entities/ores/lanthanum-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
  }--[[@as data.ResourceEntityPrototype]],
  {
    type = "autoplace-control",
    category = "resource",
    name = "pm-actinium-ore",
    localised_name = {"","[entity=pm-actinium-ore] ", {"entity-name.pm-actinium-ore"}},
    richness = true,
    order = "h"
	}--[[@as data.AutoplaceControl]],
	{
    type = "resource",
    icon_size = 64,
    name = "pm-actinium-ore",
    icon = "__periodic-madness__/graphics/icons/ores/lanthanum-ore.png",
    flags = {"placeable-neutral"},
    order= "c",
    map_color = {r=0.15, g=0.15, b=0.15},
    minable =
    {
      hardness = 1,
      mining_particle = "copper-ore-particle",
      mining_time = 2,
      fluid_amount = 50,
      required_fluid = "pm-drilling-fluid",
      result = "pm-actinium-ore"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},

    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-actinium-ore",
      order = "c",
      base_density = 12,
      base_spots_per_km2 = 1,
      regular_rq_factor_multiplier = 1.2,
      starting_rq_factor_multiplier = 1.7,
      has_starting_area_placement = false,
      additional_richness = 1500
    },

    stage_counts = {1000000, 40000, 24000, 20000, 12000, 10000, 7000, 3000},

    stages =
    {
      sheet =
      {
        filename = "__periodic-madness__/graphics/entities/ores/lanthanum-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
  }--[[@as data.ResourceEntityPrototype]],

  {
    type = "autoplace-control",
    category = "resource",
    name = "pm-zinc-chunks",
    localised_name = {"", "[entity=pm-zinc-chunks] ", {"entity-name.pm-zinc-chunks"}},
    richness = true,
    order = "a-b-b"
	}--[[@as data.AutoplaceControl]],
	{
    type = "resource",
    icon_size = 64,
    name = "pm-zinc-chunks",
    icon = "__periodic-madness__/graphics/icons/ores/zinc-chunks.png",
    flags = {"placeable-neutral"},
    order = "",
    map_color = {r=0.90, g=0.7, b=0.59},
    minable =
    {
      hardness = 1,
      mining_particle = "iron-ore-particle",
      mining_time = 1,
      result = "pm-zinc-chunk"
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-zinc-chunks",
      order = "b",
      base_density = 8,
      base_spots_per_km2 = 2,
      has_starting_area_placement = true,
      regular_rq_factor_multiplier = 1.5,
      starting_rq_factor_multiplier = 1.9,
    },
    stage_counts = {20000, 10000, 6500, 3000, 1500, 500, 220, 50},
    stages =
    {
      sheet =
      {
        filename = "__periodic-madness__/graphics/entities/ores/zinc-ore.png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    }
  }--[[@as data.ResourceEntityPrototype]],
  {
    type = "autoplace-control",
    name = "pm-mixed-noble-gas",
    localised_name = {"", "[entity=pm-mixed-noble-gas] ", {"entity-name.pm-mixed-noble-gas"}},
    richness = true,
    order = "a-e",
    category = "resource"
  },
  {
    type = "resource",
    name = "pm-mixed-noble-gas",
    icon = "__periodic-madness__/graphics/icons/fluids/mixed-noble-gas.png",
    flags = {"placeable-neutral"},
    category = "basic-fluid",
    subgroup = "mineable-fluids",
    order= "a",
    infinite = true,
    highlight = true,
    minimum = 30000,
    normal = 300000,
    infinite_depletion_amount = 10,
    resource_patch_search_radius = 12,
    tree_removal_probability = 0.5,
    tree_removal_max_distance = 32 * 32,
    minable =
    {
      mining_time = 1,
      results =
      {
        {
          type = "fluid",
          name = "pm-mixed-noble-gas",
          amount_min = 10,
          amount_max = 10,
          independent_probability = 1
        }
      }
    },
    walking_sound = tile_sounds.walking.oil({}),
    driving_sound = tile_sounds.driving.oil,
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    autoplace = resource_autoplace.resource_autoplace_settings
    {
      name = "pm-mixed-noble-gas",
      order = "c", -- Other resources are "b"; oil won't get placed if something else is already there.
      base_density = 8.2,
      base_spots_per_km2 = 1.2,
      random_probability = 1/48,
      random_spot_size_minimum = 1,
      random_spot_size_maximum = 1, -- don't randomize spot size
      additional_richness = 220000, -- this increases the total everywhere, so base_density needs to be decreased to compensate
      has_starting_area_placement = false,
      regular_rq_factor_multiplier = 1
    },
    stage_counts = {0},
    stages =
    {
      sheet = util.sprite_load("__base__/graphics/entity/crude-oil/crude-oil",
      {
        priority = "extra-high",
        scale = 0.5,
        variation_count = 1,
        frame_count = 4,
        tint = {0.8, 0.8, 1}
      })
    },
    draw_stateless_visualisation_under_building = false,
    stateless_visualisation =
    {
      {
        count = 1,
        render_layer = "smoke",
        animation = {
          filename = "__base__/graphics/entity/crude-oil/oil-smoke-outer.png",
          frame_count = 47,
          line_length = 16,
          width = 90,
          height = 188,
          animation_speed = 0.3,
          shift = util.by_pixel(-2, 24 -152),
          scale = 1.5,
          tint = util.multiply_color({r=0.55, g=0.5, b=0.6}, 0.2)
        }
      },
      {
        count = 1,
        render_layer = "smoke",
        animation = {
          filename = "__base__/graphics/entity/crude-oil/oil-smoke-inner.png",
          frame_count = 47,
          line_length = 16,
          width = 40,
          height = 84,
          animation_speed = 0.3,
          shift = util.by_pixel(0, 24 -78),
          scale = 1.5,
          tint = util.multiply_color({r=0.7, g=0.7, b=0.9}, 0.35)
        }
      }
    },
    map_color = {0.573, 0.729, 0.741},
    map_grid = false
  },
})
data.raw["resource"]["iron-ore"].minable =
{
  hardness = 1,
  mining_particle = "iron-ore-particle",
  mining_time = 1,
  result = "pm-iron-chunk"
}

data.raw["resource"]["copper-ore"].minable =
{
  hardness = 1,
  mining_particle = "copper-ore-particle",
  mining_time = 1,
  result = "pm-copper-chunk"
}
data.raw["resource"]["stone"].autoplace = resource_autoplace.resource_autoplace_settings
{
    name = "stone",
    base_density = 6,
    has_starting_area_placement = true,
    regular_rq_factor_multiplier = 1.05,
    starting_rq_factor_multiplier = 1.25
}

local AcidPlant = table.deepcopy(data.raw["assembling-machine"]["chemical-plant"])

AcidPlant.name = "pm-acid-plant"
AcidPlant.max_health = 300
AcidPlant.crafting_speed = 1
AcidPlant.energy_usage = "100kW"
AcidPlant.crafting_categories = {"pm-acids"}
AcidPlant.minable = {mining_time = 0.1, result = "pm-acid-plant"}
AcidPlant.module_slots = 3
AcidPlant.icon = "__periodic-madness__/graphics/icons/buildings/acid-plant.png"
AcidPlant.graphics_set--[[@cast -?]].animation = make_4way_animation_from_spritesheet({ layers =
{
  {
    filename = "__periodic-madness__/graphics/entities/buildings/acid-plant/acid-plant.png",
    width = 220,
    height = 292,
    frame_count = 24,
    line_length = 12,
    shift = util.by_pixel(0.5, -9),
    scale = 0.5
  },
  {
    filename = "__base__/graphics/entity/chemical-plant/chemical-plant-shadow.png",
    width = 312,
    height = 222,
    repeat_count = 24,
    frame_count = 1,
    shift = util.by_pixel(27, 6),
    draw_as_shadow = true,
    scale = 0.5
  }
}})--[[@as data.Animation4Way]]

data:extend{(AcidPlant)}

if data.raw["utility-constants"].default.select_slot_row_count == 10 then
  data.raw["utility-constants"].default.select_slot_row_count = 12
  data.raw["utility-constants"].default.select_group_row_count = 7
end

local map_gen_setting = data.raw["planet"]["nauvis"].map_gen_settings
---@cast map_gen_setting -?
local nauvis_controls = map_gen_setting.autoplace_controls
local nauvis_entity_settings = map_gen_setting.autoplace_settings--[[@cast -?]].entity.settings
---@cast nauvis_controls -?
---@cast nauvis_entity_settings -?

nauvis_controls["pm-nickel-chunks"] = {}
nauvis_entity_settings["pm-nickel-chunks"] = {}
nauvis_controls["pm-zinc-chunks"] = {}
nauvis_entity_settings["pm-zinc-chunks"] = {}
nauvis_controls["pm-transition-metals"] = {}
nauvis_entity_settings["pm-transition-metals"] = {}
nauvis_controls["pm-post-transition-metals"] = {}
nauvis_entity_settings["pm-post-transition-metals"] = {}
nauvis_controls["pm-metalloids"] = {}
nauvis_entity_settings["pm-metalloids"] = {}
nauvis_controls["pm-alkali-metals"] = {}
nauvis_entity_settings["pm-alkali-metals"] = {}
nauvis_controls["pm-alkaline-earth-metals"] = {}
nauvis_entity_settings["pm-alkaline-earth-metals"] = {}
nauvis_controls["pm-mixed-noble-gas"] = {}
nauvis_entity_settings["pm-mixed-noble-gas"] = {}
nauvis_controls["pm-lanthanum-ore"] = {}
nauvis_entity_settings["pm-lanthanum-ore"] = {}

data.raw["resource"]["iron-ore"].icon = "__periodic-madness__/graphics/icons/ores/iron-chunks.png"
data.raw["resource"]["copper-ore"].icon = "__periodic-madness__/graphics/icons/ores/copper-chunks.png"

--MARK: Bot speed multiplier
local vanadium_speed_setting = ({
  ["0.25x"] = 0.055 * 0.25,
  ["0.5x"] = 0.055 * 0.5,
  ["0.75x"] = 0.055 * 0.75,
  ["1x"] = 0.055,
  ["1.25x"] = 0.055 * 1.25,
  ["1.5x"] = 0.055 * 1.5,
  ["1.75x"] = 0.055 * 1.75,
  ["2x"] = 0.55 * 2,

})[settings.startup["pm-vanadium-robot-speed-multiplier"].value]
data.raw["construction-robot"]["construction-robot"].speed = vanadium_speed_setting
data.raw["logistic-robot"]["logistic-robot"].speed = vanadium_speed_setting

local lithium_speed_setting = ({
  ["0.25x"] = 0.08 * 0.25,
  ["0.5x"] = 0.08 * 0.5,
  ["0.75x"] = 0.08 * 0.75,
  ["1x"] = 0.08,
  ["1.25x"] = 0.08 * 1.25,
  ["1.5x"] = 0.08 * 1.5,
  ["1.75x"] = 0.08 * 1.75,
  ["2x"] = 0.08 * 2,

})[settings.startup["pm-lithium-robot-speed-multiplier"].value]
data.raw["construction-robot"]["pm-lithium-construction-robot"].speed = lithium_speed_setting
data.raw["logistic-robot"]["pm-lithium-logistic-robot"].speed = lithium_speed_setting
data.raw["construction-robot"]["pm-selenium-construction-robot"].speed = 0.04 + lithium_speed_setting
data.raw["logistic-robot"]["pm-selenium-logistic-robot"].speed = 0.04 + lithium_speed_setting

--MARK: Building modules
data.raw["assembling-machine"]["pm-circuit-megassembler"].module_slots = data.raw["assembling-machine"]["pm-circuit-megassembler"].module_slots--[[@cast -?]] + settings.startup["pm-building-module-extra-slots"].value
data.raw["assembling-machine"]["pm-circuit-megassembler-MK2"].module_slots = data.raw["assembling-machine"]["pm-circuit-megassembler-MK2"].module_slots--[[@cast -?]] + settings.startup["pm-building-module-extra-slots"].value

table.insert(data.raw["character"]["character"].crafting_categories--[[@cast -?]], "pm-circuitry")

--MARK: Colourblind circuits
if settings.startup["pm-circuit-colourblind-friendly-icons"].value == true then
  data.raw["item"]["pm-electronic-breadboard"].icon = "__periodic-madness__/graphics/icons/settings/colourblind-electronic-circuit-breadboard.png"
  data.raw["item"]["electronic-circuit"].icon = "__periodic-madness__/graphics/icons/settings/colourblind-electronic-circuit.png"
  data.raw["item"]["pm-fluid-breadboard"].icon = "__periodic-madness__/graphics/icons/settings/colourblind-fluid-circuit-breadboard.png"
  data.raw["item"]["pm-fluid-circuit"].icon = "__periodic-madness__/graphics/icons/settings/colourblind-fluid-circuit.png"
  data.raw["item"]["pm-advanced-processing-breadboard"].icon = "__periodic-madness__/graphics/icons/settings/colourblind-advanced-processing-unit-breadboard.png"
  data.raw["item"]["pm-advanced-processing-unit"].icon = "__periodic-madness__/graphics/icons/settings/colourblind-advanced-processing-unit.png"
  data.raw["item"]["pm-electronic-integrated-circuits"].icon = "__periodic-madness__/graphics/icons/settings/colourblind-basic-integrated-circuits.png"
  data.raw["item"]["pm-fluid-integrated-circuits"].icon = "__periodic-madness__/graphics/icons/settings/colourblind-fluid-integrated-circuits.png"
  data.raw["item"]["pm-advanced-processing-integrated-circuits"].icon = "__periodic-madness__/graphics/icons/settings/colourblind-advanced-processing-integrated-circuits.png"
end

--[[changes centrifuge to be tintable - credit to NullPointerExempt's mod for this
local set = data.raw["assembling-machine"]["centrifuge"].graphics_set
set.default_recipe_tint = {primary = {0.2, 0.2, 0.2}}

set.working_visualisations[1].apply_recipe_tint = "primary"
set.working_visualisations[2].apply_recipe_tint = "primary"

local layers = set.working_visualisations[2].animation.layers
layers[1].filename = "__periodic-madness__/graphics/entities/buildings/centrifuge/centrifuge-C-light.png"
layers[2].filename = "__periodic-madness__/graphics/entities/buildings/centrifuge/centrifuge-B-light.png"
layers[3].filename = "__periodic-madness__/graphics/entities/buildings/centrifuge/centrifuge-A-light.png"--]]