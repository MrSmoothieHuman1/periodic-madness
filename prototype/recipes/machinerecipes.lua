--for all recipes to make buildings

data:extend({
  {
    type = "recipe",
    name = "pm-acid-plant",
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-air-filter", 1),
      PM.ingredient("pm-basic-panelling", 8),
      PM.ingredient("pm-basic-tubing", 4),
    },
    results = {
      PM.product("pm-acid-plant"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-welder",
    enabled = false,
    energy_required = 1.5,
    ingredients =
    {
      PM.ingredient("pm-basic-panelling", 5),
      PM.ingredient("stone-furnace", 1),
      PM.ingredient("pm-basic-framing", 4)
    },
    results = {
      PM.product("pm-welder"):amount(1):done()
    },
  },
  {
    type = "recipe",
    name = "pm-water-extractor",
    subgroup = "pm-water-machine",
    order = "a",
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-basic-panelling", 4),
      PM.ingredient("pm-basic-tubing", 2),
      PM.ingredient("iron-gear-wheel", 2)
    },
    results = {
      PM.product("pm-water-extractor"):amount(1):done()
    },
  },
  {
    type = "recipe",
    name = "pm-stainless-steel-storage-tank",
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-heavyweight-panelling", 8),
      PM.ingredient("pm-basic-framing", 11),
      PM.ingredient("pm-corrosion-resistant-tubing", 2),
      PM.ingredient("pm-stainless-steel-alloy", 6)
    },
    results = {
      PM.product("pm-stainless-steel-storage-tank"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-dirty-boiler",
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-nickel-plate", 5),
      PM.ingredient("pm-basic-tubing", 4)
    },
    results = {
      PM.product("pm-dirty-boiler"):amount(1):done()
    },
  },
  {
    type = "recipe",
    name = "pm-high-density-transport-belt",
    enabled = false,
    energy_required = 2,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
      PM.ingredient("express-transport-belt", 2),
      PM.ingredient("pm-advanced-electric-engine-unit", 2),
      PM.ingredient("pm-high-density-structure", 2),
      PM.ingredient("pm-advanced-processing-unit", 1),
      PM.ingredient("pm-mylar", 4),
      PM.ingredient("pm-light-lubricant", 2.5, "fluid"),
      PM.ingredient("pm-liquid-silicone", 1, "fluid")
    },
    results = {
      PM.product("pm-high-density-transport-belt"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-high-density-underground-belt",
    enabled = false,
    energy_required = 3,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
      PM.ingredient("express-underground-belt", 2),
      PM.ingredient("pm-high-density-structure", 2),
      PM.ingredient("pm-advanced-processing-unit", 1),
      PM.ingredient("pm-mylar", 2),
      PM.ingredient("pm-light-lubricant", 5, "fluid"),
      PM.ingredient("pm-liquid-silicone", 2, "fluid")
    },
    results = {
      PM.product("pm-high-density-underground-belt"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-high-density-splitter",
    enabled = false,
    energy_required = 5,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
      PM.ingredient("express-splitter", 1),
      PM.ingredient("pm-advanced-electric-engine-unit", 2),
      PM.ingredient("pm-high-density-structure", 2),
      PM.ingredient("pm-advanced-processing-unit", 2),
      PM.ingredient("pm-mylar", 2),
      PM.ingredient("pm-light-lubricant", 7.5, "fluid"),
      PM.ingredient("pm-liquid-silicone", 2.5, "fluid")
    },
    results = {
      PM.product("pm-high-density-splitter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vacuum-former-1",
    enabled = false,
    energy_required = 2,
    subgroup = "production-machine",
    order = "f",
    ingredients =
    {
      PM.ingredient("pm-heating-plating", 4),
      PM.ingredient("pm-basic-tubing", 4),
      PM.ingredient("pm-fluid-circuit", 6),
      PM.ingredient("pm-brass-cog", 2)
    },
    results = {
      PM.product("pm-vacuum-former-1"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-washing-plant-1",
    subgroup = "pm-water-machine",
    order = "d",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-basic-tubing", 10),
      PM.ingredient("steel-plate", 4),
      PM.ingredient("pm-fluid-circuit", 3)
    },
    results = {
      PM.product("pm-washing-plant-1"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-burner-crusher",
    subgroup = "pm-crushing-machine",
    order = "a",
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("iron-gear-wheel", 2),
      PM.ingredient("pm-basic-framing", 8),
      PM.ingredient("pm-nickel-plate", 1)
    },
    results = {
      PM.product("pm-burner-crusher"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-fractional-distillator",
    subgroup = "pm-oil-machine",
    order = "a",
    enabled = false,
    energy_required = 8,
    ingredients =
    {
      PM.ingredient("pm-heating-plating", 8),
      PM.ingredient("pm-corrosion-resistant-tubing", 8),
      PM.ingredient("pm-heavyweight-framing", 10),
      PM.ingredient("pm-fluid-circuit", 2),
      PM.ingredient("pm-polyethylene-plastic", 4)
    },
    results = {
      PM.product("pm-fractional-distillator"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-crusher-1",
    subgroup = "pm-crushing-machine",
    order = "b",
    enabled = false,
    energy_required = 2,
    ingredients =
    {
      PM.ingredient("steel-plate", 6),
      PM.ingredient("pm-basic-framing", 4),
      PM.ingredient("pm-basic-panelling", 8),
      PM.ingredient("electronic-circuit", 3)
    },
    results = {
      PM.product("pm-crusher-1"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-crusher-2",
    subgroup = "pm-crushing-machine",
    order = "c",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-stainless-steel-alloy", 6),
      PM.ingredient("pm-heavyweight-framing", 4),
      PM.ingredient("pm-heavyweight-panelling", 8),
      PM.ingredient("electric-engine-unit", 2),
      PM.ingredient("processing-unit", 3)
    },
    results = {
      PM.product("pm-crusher-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-fluid-catalyst-cracker",
    subgroup = "pm-oil-machine",
    order = "ca",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-brass-cog", 2),
      PM.ingredient("pm-heavyweight-panelling", 16),
      PM.ingredient("pm-heavyweight-framing", 8),
      PM.ingredient("pm-corrosion-resistant-tubing", 6),
      PM.ingredient("pm-fluid-circuit", 2)
    },
    results = {
      PM.product("pm-fluid-catalyst-cracker"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-evaporator",
    subgroup = "pm-water-machine",
    order = "c",
    energy_required = 1.5,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-basic-framing", 2),
      PM.ingredient("pm-glass-pane", 1),
      PM.ingredient("pm-basic-tubing", 4),
    },
    results = {
      PM.product("pm-evaporator"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-inator",
    subgroup = "pm-molten-machine",
    order = "a",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-heating-plating", 10),
      PM.ingredient("pipe", 3),
      PM.ingredient("pm-gold-plate", 6)
    },
    results = {
      PM.product("pm-molten-inator"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cold-inator",
    subgroup = "pm-molten-machine",
    order = "b",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-cooling-plating", 10),
      PM.ingredient("pipe", 3),
      PM.ingredient("pm-silver-plate", 6)
    },
    results = {
      PM.product("pm-cold-inator"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cold-inator-2",
    subgroup = "pm-molten-machine",
    order = "d",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-cooling-framing", 4),
      PM.ingredient("pm-cold-inator", 1),
      PM.ingredient("pm-silver-plate", 8),
      PM.ingredient("pm-fluid-circuit", 3)
    },
    results = {
      PM.product("pm-cold-inator-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-inator-2",
    subgroup = "pm-molten-machine",
    order = "c",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-molten-framing", 4),
      PM.ingredient("pm-molten-inator", 1),
      PM.ingredient("pm-gold-plate", 8),
      PM.ingredient("pm-fluid-circuit", 3)
    },
    results = {
      PM.product("pm-molten-inator-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cold-inator-3",
    categories = {"crafting-with-fluid"},
    subgroup = "pm-molten-machine",
    order = "e",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-cooling-framing", 10),
      PM.ingredient("pm-cold-inator-2", 1),
      PM.ingredient("pm-stainless-steel-alloy", 4),
      PM.ingredient("pm-liquid-silicone", 3, "fluid"),
      PM.ingredient("processing-unit", 3)
    },
    results = {
      PM.product("pm-cold-inator-3"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-inator-3",
    categories = {"crafting-with-fluid"},
    subgroup = "pm-molten-machine",
    order = "d",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-molten-framing", 10),
      PM.ingredient("pm-molten-inator-2", 1),
      PM.ingredient("pm-stainless-steel-alloy", 4),
      PM.ingredient("pm-liquid-silicone", 3, "fluid"),
      PM.ingredient("processing-unit", 3)
    },
    results = {
      PM.product("pm-molten-inator-3"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-circuit-megassembler",
    subgroup = "production-machine",
    order = "y",
    enabled = false,
    energy_required = 14,
    ingredients =
    {
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("pm-lightweight-panelling", 30),
      PM.ingredient("pm-corrosion-resistant-tubing", 20),
      PM.ingredient("advanced-circuit", 10),
      PM.ingredient("assembling-machine-2", 2),
      PM.ingredient("concrete", 10),
      PM.ingredient("electric-engine-unit", 9)
    },
    results = {
      PM.product("pm-circuit-megassembler"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-atmospheric-condenser",
    subgroup = "pm-atmospheric-machine",
    order = "a",
    enabled = false,
    energy_required = 5,
    ingredients =
    {
      PM.ingredient("pm-corrosion-resistant-tubing", 8),
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("pm-air-filter", 8),
      PM.ingredient("advanced-circuit", 5),
    },
    results = {
      PM.product("pm-atmospheric-condenser"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-stainless-steel-pipe",
    subgroup = "energy-pipe-distribution",
    order = "g",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-corrosion-resistant-tubing", 1),
      PM.ingredient("pm-stainless-steel-alloy", 2)
    },
    results =
    {
      PM.product("pm-stainless-steel-pipe"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-stainless-steel-pipe-to-ground",
    subgroup = "energy-pipe-distribution",
    order = "h",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-corrosion-resistant-tubing", 10),
      PM.ingredient("pm-stainless-steel-alloy", 5)
    },
    results =
    {
      PM.product("pm-stainless-steel-pipe-to-ground"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-science-center",
    subgroup = "pm-science-machine",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 10),
      PM.ingredient("lab", 1),
      PM.ingredient("advanced-circuit", 5),
      PM.ingredient("pm-corrosion-resistant-tubing", 8),
      PM.ingredient("pm-heavyweight-panelling", 12),
      PM.ingredient("pm-heavyweight-framing", 6)
    },
    results =
    {
      PM.product("pm-science-center"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-voltatic-charger",
    subgroup = "pm-battery-machine",
    order = "a",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-basic-panelling", 4),
      PM.ingredient("pm-basic-framing", 2),
      PM.ingredient("copper-cable", 4),
      PM.ingredient("electronic-circuit", 1)
    },
    results =
    {
      PM.product("pm-voltatic-charger"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-voltatic-discharger",
    subgroup = "pm-battery-machine",
    order = "b",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-basic-panelling", 4),
      PM.ingredient("pm-basic-framing", 2),
      PM.ingredient("copper-cable", 4),
      PM.ingredient("electronic-circuit", 1)
    },
    results =
    {
      PM.product("pm-voltatic-discharger"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-CO2-nullifer",
    subgroup = "pm-atmospheric-machine",
    order = "b",
    enabled = false,
    energy_required = 6,
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 8),
      PM.ingredient("wood", 12),
      PM.ingredient("pm-silver-plate", 6),
      PM.ingredient("pm-lightweight-panelling", 8),
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("pm-corrosion-resistant-tubing", 4)
    },
    results =
    {
      PM.product("pm-CO2-nullifer"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vacuum-former-2",
    enabled = false,
    energy_required = 6,
    subgroup = "production-machine",
    order = "g",
    ingredients =
    {
      PM.ingredient("pm-heating-plating", 8),
      PM.ingredient("pm-corrosion-resistant-tubing", 12),
      PM.ingredient("advanced-circuit", 6),
      PM.ingredient("pm-brass-cog", 4),
      PM.ingredient("pm-heavyweight-panelling", 4)
    },
    results = {
      PM.product("pm-vacuum-former-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-air-filterer",
    subgroup = "pm-atmospheric-machine",
    order = "c",
    enabled = false,
    energy_required = 8,
    ingredients =
    {
      PM.ingredient("pm-air-filter", 4),
      PM.ingredient("pm-lightweight-panelling", 12),
      PM.ingredient("advanced-circuit", 4),
      PM.ingredient("pm-platinum-plate", 6),
    },
    results = {
      PM.product("pm-air-filterer"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-washing-plant-2",
    subgroup = "pm-water-machine",
    order = "d",
    enabled = false,
    energy_required = 2,
    ingredients =
    {
      PM.ingredient("pm-corrosion-resistant-tubing", 10),
      PM.ingredient("pm-stainless-steel-alloy", 2),
      PM.ingredient("advanced-circuit", 4),
      PM.ingredient("pm-heavyweight-panelling", 12)
    },
    results = {
      PM.product("pm-washing-plant-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-greenhouse",
    subgroup = "pm-atmospheric-machine",
    order = "d",
    enabled = false,
    energy_required = 6,
    ingredients =
    {
      PM.ingredient("pm-silver-plate", 6),
      PM.ingredient("pm-glass-pane", 12),
      PM.ingredient("pm-anti-bacterial-tubing", 4),
      PM.ingredient("pm-anti-bacterial-panelling", 8),
      PM.ingredient("landfill", 4)
    },
    results = {
      PM.product("pm-greenhouse"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-factorian-bacteria-greenhouse",
    subgroup = "pm-atmospheric-machine",
    order = "e",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-anti-bacterial-tubing", 8),
      PM.ingredient("pm-anti-bacterial-panelling", 6),
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("pm-glass-pane", 16),
      PM.ingredient("advanced-circuit", 4)
    },
    results = {
      PM.product("pm-factorian-bacteria-greenhouse"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-bio-lab",
    subgroup = "pm-science-machine",
    order = "d",
    enabled = false,
    energy_required = 8,
    ingredients =
    {
      PM.ingredient("pm-lightweight-framing", 16),
      PM.ingredient("pm-anti-bacterial-panelling", 12),
      PM.ingredient("advanced-circuit", 6),
      PM.ingredient("pm-tungsten-plate", 4),
      PM.ingredient("electric-engine-unit", 2)
    },
    results =
    {
      PM.product("pm-bio-lab"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-stainless-steel-chest",
    subgroup = "storage",
    order = "ca",
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-stainless-steel-alloy", 8)
    },
    results =
    {
      PM.product("pm-stainless-steel-chest"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electric-mining-drill-2",
    subgroup = "extraction-machine",
    order = "b",
    enabled = false,
    energy_required = 2,
    ingredients =
    {
      PM.ingredient("advanced-circuit", 5),
      PM.ingredient("pm-lead-plate", 6),
      PM.ingredient("pm-gold-wire", 4),
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("pm-heavyweight-panelling", 6)
    },
    results =
    {
      PM.product("pm-electric-mining-drill-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electrolysis-plant",
    energy_required = 1,
    enabled = false,
    ingredients =
    {
      PM.ingredient("copper-plate", 2),
      PM.ingredient("pm-zinc-plate", 2),
      PM.ingredient("pm-basic-tubing", 6),
      PM.ingredient("pm-basic-panelling", 8)
    },
    results =
    {
      PM.product("pm-electrolysis-plant"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-crystallizer",
    enabled = false,
    energy_required = 3,
    ingredients =
    {
      PM.ingredient("pm-heavyweight-framing", 8),
      PM.ingredient("pm-heating-plating", 6),
      PM.ingredient("pm-cooling-plating", 6),
      PM.ingredient("advanced-circuit", 3),
      PM.ingredient("pm-corrosion-resistant-tubing", 14)
    },
    results =
    {
      PM.product("pm-crystallizer"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-solar-panel-2",
    categories = {"crafting-with-fluid"},
    enabled = false,
    energy_required = 10,
    ingredients =
    {
      PM.ingredient("solar-panel", 1),
      PM.ingredient("pm-solar-cell", 4),
      PM.ingredient("pm-indium-plate", 4),
      PM.ingredient("processing-unit", 1),
      PM.ingredient("pm-liquid-gallium", 8, "fluid")
    },
    results =
    {
      PM.product("pm-solar-panel-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cyclotron",
    energy_required = 6,
    enabled = false,
    ingredients =
    {
      PM.ingredient("electric-engine-unit", 4),
      PM.ingredient("advanced-circuit", 5),
      PM.ingredient("pm-heavyweight-framing", 16),
      PM.ingredient("pm-vanadium-redox-battery", 3),
      PM.ingredient("pm-radiation-resistant-tubing", 4),
      PM.ingredient("pm-radiation-resistant-panelling", 8)
    },
    results =
    {
      PM.product("pm-cyclotron"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-heat-exchanger-2",
    subgroup = "pm-heat-machines",
    order = "Ab",
    energy_required = 6,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-heating-plating", 25),
      PM.ingredient("pm-gold-plate", 5),
      PM.ingredient("pm-fluid-circuit", 2),
      PM.ingredient("heat-exchanger", 1)
    },
    results =
    {
      PM.product("pm-heat-exchanger-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-burn-inator",
    subgroup = "pm-oil-machine",
    order = "x",
    energy_required = 3,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-platinum-plate", 4),
      PM.ingredient("pm-air-filter", 6),
      PM.ingredient("pm-corrosion-resistant-tubing", 12),
      PM.ingredient("pm-heavyweight-framing", 16),
      PM.ingredient("pm-fluid-circuit", 8)
    },
    results =
    {
      PM.product("pm-burn-inator"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-heat-pipe-1",
    subgroup = "pm-heat-machines",
    order = "a",
    energy_required = 2,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-heating-plating", 10),
      PM.ingredient("pm-aluminium-plate", 8),
      PM.ingredient("copper-plate", 5)
    },
    results =
    {
      PM.product("pm-heat-pipe-1"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-polonium-reactor",
    energy_required = 15,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-radiation-resistant-panelling", 20),
      PM.ingredient("concrete", 100),
      PM.ingredient("advanced-circuit", 40),
      PM.ingredient("pm-radiation-resistant-tubing", 30),
      PM.ingredient("electric-engine-unit", 10),
      PM.ingredient("pm-cadnium-plate", 20)
    },
    results =
    {
      PM.product("pm-polonium-reactor"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-francium-ultracool-centrifugal-kabbalism",
    subgroup = "production-machine",
    order = "y",
    energy_required = 10,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-radiation-resistant-panelling", 10),
      PM.ingredient("pm-radiation-resistant-tubing", 20),
      PM.ingredient("electric-engine-unit", 4),
      PM.ingredient("processing-unit", 20),
      PM.ingredient("pm-thallium-plate", 16)
    },
    results =         --hi smelloy
    {
      PM.product("pm-francium-ultracool-centrifugal-kabbalism"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-evaporator-2",
    enabled = false,
    subgroup = "pm-water-machine",
    order = "c",
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-evaporator", 1),
      PM.ingredient("pm-corrosion-resistant-tubing", 8),
      PM.ingredient("pm-fluid-circuit", 2),
      PM.ingredient("pm-heating-plating", 6)
    },
    results =
    {
      PM.product("pm-evaporator-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electrolysis-plant-2",
    enabled = false,
    energy_required = 3,
    ingredients =
    {
      PM.ingredient("pm-electrolysis-plant", 1),
      PM.ingredient("processing-unit", 3),
      PM.ingredient("pm-zirconia", 6),
      PM.ingredient("pm-heavyweight-panelling", 5),
      PM.ingredient("pm-corrosion-resistant-tubing", 12)
    },
    results =
    {
      PM.product("pm-electrolysis-plant-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-leaching-field",
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-corrosion-resistant-tubing", 24),
      PM.ingredient("pm-fluid-circuit", 8),
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("pm-heavyweight-panelling", 16),
    },
    results =
    {
      PM.product("pm-leaching-field"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-battery-charger",
    subgroup = "pm-battery-machine",
    order = "c",
    enabled = false,
    ingredients =
    {
      PM.ingredient("copper-cable", 10),
      PM.ingredient("pm-polyethylene-plastic", 4),
      PM.ingredient("pm-fluid-circuit", 2),
      PM.ingredient("advanced-circuit", 4),
      PM.ingredient("pm-heavyweight-framing", 8)
    },
    results =
    {
      PM.product("pm-battery-charger"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-battery-discharger",
    subgroup = "pm-battery-machine",
    order = "d",
    enabled = false,
    ingredients =
    {
      PM.ingredient("copper-cable", 10),
      PM.ingredient("pm-polyethylene-plastic", 4),
      PM.ingredient("pm-fluid-circuit", 4),
      PM.ingredient("advanced-circuit", 2),
      PM.ingredient("pm-heavyweight-framing", 8)
    },
    results =
    {
      PM.product("pm-battery-discharger"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-stainless-steel-pump",
    subgroup = "energy-pipe-distribution",
    order = "b[pipe]-d[pump]",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-stainless-steel-alloy", 4),
      PM.ingredient("engine-unit", 2),
      PM.ingredient("pm-heavyweight-framing", 8),
      PM.ingredient("pm-heavyweight-panelling", 8),
    },
    results =
    {
      PM.product("pm-stainless-steel-pump"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-chemical-plant-2",
    enabled = false,
    energy_required = 2.5,
    ingredients = 
    {
      PM.ingredient("chemical-plant", 1),
      PM.ingredient("pm-stainless-steel-alloy", 6),
      PM.ingredient("pm-fluid-circuit", 6),
      PM.ingredient("processing-unit", 3),
      PM.ingredient("pm-corrosion-resistant-tubing", 8),
      PM.ingredient("electric-engine-unit", 2)
    },
    results = 
    {
      PM.product("pm-chemical-plant-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-transport-belt",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-polyethylene-plastic", 2),
      PM.ingredient("pm-solid-lubricant", 2),
      PM.ingredient("pm-stainless-steel-alloy", 2),
      PM.ingredient("fast-transport-belt", 1),
    },
    results = {
      PM.product("pm-advanced-transport-belt"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-underground-belt",
    enabled = false,
    energy_required = 2,
    ingredients =
    {
      PM.ingredient("fast-underground-belt", 2),
      PM.ingredient("pm-solid-lubricant", 4),
      PM.ingredient("pm-stainless-steel-alloy", 2),
    },
    results = {
      PM.product("pm-advanced-underground-belt"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-splitter",
    enabled = false,
    energy_required = 3,
    ingredients =
    {
      PM.ingredient("fast-splitter", 1),
      PM.ingredient("pm-polyethylene-plastic", 4),
      PM.ingredient("pm-solid-lubricant", 4),
      PM.ingredient("pm-basic-motor", 2)
    },
    results = {
      PM.product("pm-advanced-splitter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-heat-pipe-3",
    energy_required = 2,
    enabled = false,
    ingredients =
    {
      PM.ingredient("heat-pipe", 1),
      PM.ingredient("pm-industrial-grade-silicon-ore", 5),
      PM.ingredient("pm-stainless-steel-alloy", 10)
    },
    results =
    {
      PM.product("pm-heat-pipe-3"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-heat-furnace",
    categories = {"crafting-with-fluid"},
    subgroup = "smelting-machine",
    order = "e",
    energy_required = 5,
    enabled = false,
    ingredients = 
    {
      PM.ingredient("processing-unit", 3),
      PM.ingredient("electric-furnace", 1),
      PM.ingredient("pm-molten-framing", 12),
      PM.ingredient("pm-tungsten-plate", 3),
      PM.ingredient("pm-liquid-silicone", 4, "fluid")
    },
    results = 
    {
      PM.product("pm-heat-furnace"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electric-furnace-2",
    categories = {"crafting-with-fluid"},
    subgroup = "smelting-machine",
    order = "e",
    energy_required = 5,
    enabled = false,
    ingredients = 
    {
      PM.ingredient("processing-unit", 3),
      PM.ingredient("electric-furnace", 1),
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("pm-titanium-plate", 3),
      PM.ingredient("pm-liquid-silicone", 4, "fluid")
    },
    results = 
    {
      PM.product("pm-electric-furnace-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-fluid-turbine",
    subgroup = "pm-heat-machines",
    order = "A",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-heating-plating", 5),
      PM.ingredient("pm-stainless-steel-pipe", 2),
      PM.ingredient("pm-heavyweight-framing", 6)
    },
    results = {
      PM.product("pm-fluid-turbine"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-concrete-wall",
    enabled = false,
    energy_required = 4,
    categories = {"crafting-with-fluid"},
    subgroup = "defensive-structure",
    order = "aa",
    ingredients =
    {
      PM.ingredient("concrete", 6),
      PM.ingredient("pm-molten-lead", 1, "fluid"),
      PM.ingredient("pm-thallium-plate", 3)
    },
    results =
    {
      PM.product("pm-concrete-wall"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-bio-wall",
    enabled = false,
    energy_required = 4,
    categories = {"crafting-with-fluid"},
    subgroup = "defensive-structure",
    order = "ab",
    ingredients =
    {
      PM.ingredient("stone-wall", 1),
      PM.ingredient("pm-bacteriaed-agar-solution", 10, "fluid"),
      PM.ingredient("pm-cellouse-pulp", 15, "fluid"),
      PM.ingredient("pm-heavyweight-framing", 4)
    },
    results =
    {
      PM.product("pm-bio-wall"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-solar-panel-3",
    categories = {"crafting-with-fluid"},
    enabled = false,
    energy_required = 15,
    ingredients =
    {
      PM.ingredient("pm-solar-panel-2", 1),
      PM.ingredient("pm-cadmium-telluride", 4),
      PM.ingredient("pm-magnesium-chloride", 4),
      PM.ingredient("pm-light-coolant", 2, "fluid")
    },
    results =
    {
      PM.product("pm-solar-panel-3"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-mixing-tank-1",
    subgroup = "pm-water-machine",
    enabled = false,
    energy_required = 6,
    ingredients = 
    {
      PM.ingredient("stone-brick", 8),
      PM.ingredient("pm-fluid-circuit", 3),
      PM.ingredient("pm-basic-framing", 16),
      PM.ingredient("pm-stainless-steel-alloy", 3),
      PM.ingredient("pm-brass-cog", 4)
    },
    results = 
    {
      PM.product("pm-mixing-tank-1"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-mixing-tank-2",
    subgroup = "pm-water-machine",
    enabled = false,
    energy_required = 6,
    ingredients = 
    {
      PM.ingredient("concrete", 8),
      PM.ingredient("pm-mixing-tank-1", 1),
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("pm-corrosion-resistant-tubing", 8),
      PM.ingredient("processing-unit", 3)
    },
    results = 
    {
      PM.product("pm-mixing-tank-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-express-inserter",
    enabled = false,
    energy_required = 1,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-express-inserters",
    order = "a",
    ingredients = 
    {
      PM.ingredient("fast-inserter", 1),
      PM.ingredient("processing-unit", 1),
      PM.ingredient("electric-engine-unit", 2),
      PM.ingredient("pm-coolant", 2.5, "fluid")
    },
    results = 
    {
      PM.product("pm-express-inserter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-express-long-handed-inserter",
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-express-inserters",
    order = "b",
    energy_required = 1,
    ingredients = 
    {
      PM.ingredient("long-handed-inserter", 1),
      PM.ingredient("processing-unit", 1),
      PM.ingredient("electric-engine-unit", 2),
      PM.ingredient("pm-brass-cog", 10),
      PM.ingredient("pm-coolant", 2.5, "fluid")
    },
    results = 
    {
      PM.product("pm-express-long-handed-inserter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-express-bulk-inserter",
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-express-inserters",
    order = "c",
    energy_required = 1,
    ingredients = 
    {
      PM.ingredient("bulk-inserter", 1),
      PM.ingredient("processing-unit", 5),
      PM.ingredient("advanced-circuit", 5),
      PM.ingredient("electric-engine-unit", 2),
      PM.ingredient("pm-coolant", 2.5, "fluid")
    },
    results = 
    {
      PM.product("pm-express-bulk-inserter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-beacon-2",
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    subgroup = "module",
    order = "b",
    ingredients = 
    {
      PM.ingredient("pm-travelling-wave-amplifier-tube", 1),
      PM.ingredient("beacon", 1),
      PM.ingredient("pm-polytetrafluoroethylene", 5),
      PM.ingredient("pm-coolant", 2, "fluid"),
      PM.ingredient("pm-heavy-lubricant", 2, "fluid")
    },
    results = 
    {
      PM.product("pm-beacon-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-hub-beacon",
    enabled = false,
    energy_required = 20,
    categories = {"crafting-with-fluid"},
    subgroup = "module",
    order = "c",
    ingredients = 
    {
      PM.ingredient("pm-travelling-wave-amplifier-tube", 2),
      PM.ingredient("advanced-circuit", 10),
      PM.ingredient("pm-chromium-ore", 14),
      PM.ingredient("pm-polytetrafluoroethylene", 6),
      PM.ingredient("pm-heavyweight-framing", 16),
      PM.ingredient("pm-heavy-lubricant", 2, "fluid")
    },
    results = 
    {
      PM.product("pm-hub-beacon"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-proximity-beacon",
    enabled = false,
    energy_required = 10,
    categories = {"crafting-with-fluid"},
    subgroup = "module",
    order = "d",
    ingredients = 
    {
      PM.ingredient("pm-travelling-wave-amplifier-tube", 2),
      PM.ingredient("advanced-circuit", 14),
      PM.ingredient("pm-chromium-ore", 10),
      PM.ingredient("pm-polytetrafluoroethylene", 6),
      PM.ingredient("pm-lightweight-framing", 12),
      PM.ingredient("pm-coolant", 2, "fluid")
    },
    results = 
    {
      PM.product("pm-proximity-beacon"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electric-boiler-1",
    enabled = false,
    energy_required = 6,
    ingredients = 
    {
      PM.ingredient("pm-fluid-circuit", 4),
      PM.ingredient("electric-engine-unit", 1),
      PM.ingredient("pm-corrosion-resistant-tubing", 8),
      PM.ingredient("pm-heating-plating", 8)
    },
    results = 
    {
      PM.product("pm-electric-boiler-1"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electric-boiler-2",
    enabled = false,
    energy_required = 6,
    categories = {"crafting-with-fluid"},
    ingredients = 
    {
      PM.ingredient("pm-electric-boiler-1", 1),
      PM.ingredient("processing-unit", 3),
      PM.ingredient("pm-liquid-silicone", 2, "fluid"),
      PM.ingredient("pm-molten-framing", 8)
    },
    results = 
    {
      PM.product("pm-electric-boiler-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cooling-plant",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-brass-cog", 6),
      PM.ingredient("pm-corrosion-resistant-tubing", 8),
      PM.ingredient("pm-fluid-circuit", 4),
      PM.ingredient("pm-heavyweight-framing", 15)
    },
    results = 
    {
      PM.product("pm-cooling-plant"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-washing-plant-3",
    categories = {"crafting-with-fluid"},
    subgroup = "pm-water-machine",
    order = "da",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-washing-plant-2", 1),
      PM.ingredient("pm-liquid-silicone", 2, "fluid"),
      PM.ingredient("processing-unit", 3),
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("pm-polyethylene-plastic", 4)
    },
    results = {
      PM.product("pm-washing-plant-3"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-roboport-2",
    subgroup = "logistic-network",
    order = "c[signal]-b[roboport]",
    enabled = false,
    energy_required = 5,
    ingredients = 
    {
      PM.ingredient("roboport", 1),
      PM.ingredient("advanced-circuit", 10),
      PM.ingredient("pm-polytetrafluoroethylene", 4),
      PM.ingredient("electric-engine-unit", 4),
      PM.ingredient("pm-lithium-ion-battery", 6)
    },
    results = 
    {
      PM.product("pm-roboport-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-construction-repeater",
    subgroup = "logistic-network",
    order = "c[signal]-c[roboport]",
    enabled = false,
    energy_required = 3,
    ingredients = 
    {
      PM.ingredient("pm-lithium-sulfur-battery", 3),
      PM.ingredient("advanced-circuit", 5),
      PM.ingredient("pm-lightweight-framing", 14),
      PM.ingredient("pm-travelling-wave-amplifier-tube", 1)
    },
    results = 
    {
      PM.product("pm-construction-repeater"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-logistic-repeater",
    subgroup = "logistic-network",
    order = "c[signal]-d[roboport]",
    enabled = false,
    energy_required = 3,
    ingredients = 
    {
      PM.ingredient("pm-lithium-sulfur-battery", 3),
      PM.ingredient("advanced-circuit", 5),
      PM.ingredient("pm-lightweight-framing", 14),
      PM.ingredient("pm-travelling-wave-amplifier-tube", 1)
    },
    results = 
    {
      PM.product("pm-logistic-repeater"):amount(1):done()
    }
  },
    {
    type = "recipe",
    name = "pm-longer-handed-inserter",
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "inserter",
    order = "da",
    energy_required = 1,
    ingredients = 
    {
      PM.ingredient("long-handed-inserter", 1),
      PM.ingredient("electric-engine-unit", 1),
      PM.ingredient("pm-heavyweight-framing", 4),
      PM.ingredient("pm-heavy-lubricant", 1.5, "fluid")
    },
    results = 
    {
      PM.product("pm-longer-handed-inserter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-RTG",
    enabled = false,
    energy_required = 6,
    ingredients = 
    {
      PM.ingredient("pm-radiation-resistant-panelling", 20),
      PM.ingredient("pm-heavyweight-framing", 12),
      PM.ingredient("advanced-circuit", 8),
      PM.ingredient("pm-corrosion-resistant-tubing", 8)
    },
    results = 
    {
      PM.product("pm-RTG"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-coil-heater",
    subgroup = "pm-coils",
    order = "x",
    enabled = false,
    energy_required = 9,
    ingredients = 
    {
      PM.ingredient("pm-uhrlumin-plate", 4),
      PM.ingredient("pm-heating-plating", 12),
      PM.ingredient("advanced-circuit", 6),
      PM.ingredient("pm-lightweight-framing", 10)
    },
    results =
    {
      PM.product("pm-coil-heater"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-osmium-pipe",
    enabled = false,
    energy_required = 2,
    categories = {"crafting-with-fluid"},
    ingredients = 
    {
      PM.ingredient("pm-osmiridium-plate", 2),
      PM.ingredient("pm-liquid-silicone", 2.5, "fluid"),
      PM.ingredient("pm-corrosion-resistant-tubing", 4)
    },
    results =
    {
      PM.product("pm-osmium-pipe"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-assembling-machine-4",
    enabled = false,
    energy_required = 2,
    categories = {"crafting-with-fluid"},
    ingredients = 
    {
      PM.ingredient("assembling-machine-3", 1),
      PM.ingredient("pm-advanced-electric-engine-unit", 1),
      PM.ingredient("pm-coolant", 2, "fluid"),
      PM.ingredient("processing-unit", 5)
    },
    results =
    {
      PM.product("pm-assembling-machine-4"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sideserter",
    enabled = false,
    energy_required = 1,
    ingredients = 
    {
      PM.ingredient("fast-inserter", 1),
      PM.ingredient("pm-advanced-electric-engine-unit", 1),
      PM.ingredient("pm-polyethylene-plastic", 5),
      PM.ingredient("processing-unit", 1)
    },
    results = 
    {
      PM.product("pm-sideserter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-long-handed-sideserter",
    enabled = false,
    energy_required = 1,
    ingredients = 
    {
      PM.ingredient("long-handed-inserter", 1),
      PM.ingredient("pm-advanced-electric-engine-unit", 1),
      PM.ingredient("pm-polyethylene-plastic", 6),
      PM.ingredient("processing-unit", 1)
    },
    results = 
    {
      PM.product("pm-long-handed-sideserter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-bulk-sideserter",
    enabled = false,
    energy_required = 1,
    ingredients = 
    {
      PM.ingredient("bulk-inserter", 1),
      PM.ingredient("pm-advanced-electric-engine-unit", 1),
      PM.ingredient("pm-polyethylene-plastic", 3),
      PM.ingredient("processing-unit", 2)
    },
    results = 
    {
      PM.product("pm-bulk-sideserter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-circuit-megassembler-MK2",
    subgroup = "production-machine",
    order = "y",
    enabled = false,
    energy_required = 28,
    ingredients =
    {
      PM.ingredient("pm-heavyweight-framing", 24),
      PM.ingredient("pm-lightweight-panelling", 45),
      PM.ingredient("pm-corrosion-resistant-tubing", 35),
      PM.ingredient("processing-unit", 10),
      PM.ingredient("assembling-machine-3", 2),
      PM.ingredient("refined-concrete", 10),
      PM.ingredient("pm-advanced-electric-engine-unit", 8)
    },
    results = 
    {
      PM.product("pm-circuit-megassembler-MK2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-stone-coke-oven",
    enabled = false,
    energy_required = 0.5,
    ingredients =
    {
      PM.ingredient("stone", 5),
      PM.ingredient("pm-basic-panelling", 6),
      PM.ingredient("pm-basic-framing", 4)
    },
    results = 
    {
      PM.product("pm-stone-coke-oven"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-stone-coke-oven-2",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-stone-coke-oven", 1),
      PM.ingredient("pm-lightweight-panelling", 6),
      PM.ingredient("electronic-circuit", 2)
    },
    results = 
    {
      PM.product("pm-stone-coke-oven-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-stone-coke-oven-3",
    enabled = false,
    energy_required = 2,
    ingredients = 
    {
      PM.ingredient("pm-stone-coke-oven-2", 1),
      PM.ingredient("pm-fluid-circuit", 2),
      PM.ingredient("pm-molten-framing", 8),
      PM.ingredient("pm-heavyweight-framing", 6)
    },
    results =
    {
      PM.product("pm-stone-coke-oven-3"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electric-coke-oven",
    enabled = false,
    energy_required = 3,
    ingredients = 
    {
        PM.ingredient("advanced-circuit", 2),
        PM.ingredient("pm-corrosion-resistant-tubing", 12),
        PM.ingredient("pm-molten-framing", 4),
        PM.ingredient("pm-heavyweight-framing", 8)
    },
    results = 
    {
        PM.product("pm-electric-coke-oven"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-osmium-pipe-to-ground",
    categories = {"crafting-with-fluid"},
    enabled = false,
    energy_required = 2,
    ingredients = 
    {
        PM.ingredient("pm-corrosion-resistant-tubing", 15),
        PM.ingredient("pm-osmiridium-plate", 6),
        PM.ingredient("pm-liquid-silicone", 10, "fluid")
    },
    results = 
    {
        PM.product("pm-osmium-pipe-to-ground"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electric-mining-drill-3",
    enabled = false,
    energy_required = 4,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
      PM.ingredient("pm-electric-mining-drill-2", 1),
      PM.ingredient("pm-high-density-structure", 3),
      PM.ingredient("pm-fluid-circuit", 4),
      PM.ingredient("pm-advanced-processing-unit", 2),
      PM.ingredient("pm-advanced-electric-engine-unit", 1),
      PM.ingredient("pm-light-lubricant", 5, "fluid")
    },
    results =
    {
      PM.product("pm-electric-mining-drill-3"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electronic-laser-etcher",
    enabled = false,
    energy_required = 5,
    ingredients = 
    {
        PM.ingredient("pm-YAG-laser-head", 2),
        PM.ingredient("processing-unit", 3),
        PM.ingredient("pm-corrosion-resistant-tubing", 12),
        PM.ingredient("refined-concrete", 6),
        PM.ingredient("pm-heavyweight-framing", 8)
    },
    results = 
    {
        PM.product("pm-electronic-laser-etcher"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-atmospheric-condenser-2",
    subgroup = "pm-atmospheric-machine",
    order = "aa",
    enabled = false,
    energy_required = 5,
    ingredients =
    {
      PM.ingredient("pm-corrosion-resistant-tubing", 12),
      PM.ingredient("pm-atmospheric-condenser", 1),
      PM.ingredient("pm-air-filter", 4),
      PM.ingredient("pm-advanced-processing-unit", 2),
      PM.ingredient("pm-high-density-structure", 3)
    },
    results = {
      PM.product("pm-atmospheric-condenser-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-geothermal-plant",
    enabled = false,
    energy_required = 8,
    ingredients = 
    {
        PM.ingredient("electric-mining-drill", 1),
        PM.ingredient("pm-heavyweight-framing", 12),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("electric-engine-unit", 3)
    },
    results = 
    {
        PM.product("pm-geothermal-plant"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-mixing-tank-3",
    enabled = false,
    energy_required = 6,
    ingredients =
    {
        PM.ingredient("pm-mixing-tank-2", 1),
        PM.ingredient("refined-concrete", 6),
        PM.ingredient("pm-fluid-circuit", 2),
        PM.ingredient("processing-unit", 2),
        PM.ingredient("pm-advanced-electric-engine-unit", 1)
    },
    results =
    {
        PM.product("pm-mixing-tank-3"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-fluid-turbine",
    enabled = false,
    energy_required = 4,
    ingredients = 
    {
        PM.ingredient("pm-heating-plating", 4),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("engine-unit", 2),
        PM.ingredient("pm-heavyweight-framing", 12)
    },
    results =
    {
        PM.product("pm-fluid-turbine"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-fluid-generator",
    enabled = false,
    energy_required = 4,
    ingredients = 
    {
        PM.ingredient("pm-heating-plating", 6),
        PM.ingredient("pm-corrosion-resistant-tubing", 12),
        PM.ingredient("engine-unit", 3),
        PM.ingredient("pm-heavyweight-framing", 16)
    },
    results =
    {
        PM.product("pm-fluid-generator"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-tidal-power-plant",
    enabled = false,
    energy_required = 3,
    ingredients = 
    {
        PM.ingredient("pm-fluid-circuit", 2),
        PM.ingredient("pm-vulcanised-rubber", 4),
        PM.ingredient("pm-basic-panelling", 8)
    },
    results = 
    {
        PM.product("pm-tidal-power-plant"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-blast-furnace",
    enabled = false,
    energy_required = 4,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("electric-furnace", 1),
        PM.ingredient("pm-corrosion-resistant-tubing", 12),
        PM.ingredient("pm-heavyweight-framing", 16),
        PM.ingredient("processing-unit", 2),
        PM.ingredient("pm-heavy-lubricant", 2.5, "fluid"),
        PM.ingredient("pm-liquid-silicone", 2.5, "fluid")
    },
    results =
    {
        PM.product("pm-blast-furnace"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cryogenic-plant",
    enabled = false,
    energy_required = 8,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-cooling-framing", 20),
        PM.ingredient("pm-light-coolant", 7.5, "fluid"),
        PM.ingredient("pm-light-lubricant", 5, "fluid"),
        PM.ingredient("pm-corrosion-resistant-tubing", 18),
        PM.ingredient("low-density-structure", 4),
        PM.ingredient("pm-inconel-625-plate", 4)
    },
    results =
    {
        PM.product("pm-cryogenic-plant"): amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-steam-turbine",
    enabled = false,
    energy_required = 6,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("steam-turbine", 1),
        PM.ingredient("pm-advanced-electric-engine-unit", 2),
        PM.ingredient("pm-molten-framing", 8),
        PM.ingredient("pm-light-lubricant", 3, "fluid"),
        PM.ingredient("pm-heavyweight-panelling", 12)
    },
    results = 
    {
        PM.product("pm-advanced-steam-turbine"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-alpha-inator",
    energy_required = 4,
    enabled = false,
    ingredients =
    {
        PM.ingredient("pm-radiation-resistant-panelling", 10),
        PM.ingredient("pm-glass-pane", 6),
        PM.ingredient("concrete", 8),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("pm-fluid-circuit", 2)
    },
    results =
    {
      PM.product("pm-alpha-inator"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-beta-inator",
    energy_required = 4,
    enabled = false,
    ingredients =
    {
        PM.ingredient("pm-radiation-resistant-panelling", 12),
        PM.ingredient("pm-glass-pane", 6),
        PM.ingredient("concrete", 10),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("pm-fluid-circuit", 2)
    },
    results =
    {
      PM.product("pm-beta-inator"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-liquid-science-plant",
    energy_required = 4,
    enabled = false,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-advanced-processing-unit", 4),
        PM.ingredient("pm-borosilicate-glass", 8),
        PM.ingredient("pm-corrosion-resistant-tubing", 24),
        PM.ingredient("pm-high-density-structure", 3),
        PM.ingredient("pm-lightweight-panelling", 16),
        PM.ingredient("pm-light-coolant", 5, "fluid"),
        PM.ingredient("pm-light-lubricant", 5, "fluid")
    },
    results =
    {
      PM.product("pm-liquid-science-plant"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-research-supercluster",
    energy_required = 8,
    enabled = false,
    categories = {"crafting-with-fluid"},
    ingredients = 
    {
        PM.ingredient("low-density-structure", 12),
        PM.ingredient("pm-high-density-structure", 24),
        PM.ingredient("pm-advanced-processing-unit", 25),
        PM.ingredient("pm-science-center", 1),
        PM.ingredient("pm-bio-lab", 1),
        PM.ingredient("pm-high-density-transport-belt", 1),
        PM.ingredient("pm-heavyweight-panelling", 64),
        PM.ingredient("pm-corrosion-resistant-tubing", 48),
        PM.ingredient("pm-anti-bacterial-tubing", 24),
        PM.ingredient("refined-concrete", 32),
        PM.ingredient("pm-liquid-silicone", 30, "fluid")
    },
    results =
    {
        PM.product("pm-research-supercluster"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-salt-thorium-reactor",
    energy_required = 12,
    enabled = false,
    categories = {"crafting-with-fluid"},
    ingredients = 
    {
        PM.ingredient("pm-molten-framing", 36),
        PM.ingredient("pm-radiation-resistant-panelling", 64),
        PM.ingredient("refined-concrete", 50),
        PM.ingredient("pm-radiation-resistant-tubing", 40),
        PM.ingredient("pm-advanced-processing-unit", 20),
        PM.ingredient("pm-advanced-electric-engine-unit", 10),
        PM.ingredient("pm-high-density-structure", 8),
        PM.ingredient("pm-light-lubricant", 25, "fluid"),
    },
    results =
    {
        PM.product("pm-molten-salt-thorium-reactor"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-uranium-233-reactor",
    energy_required = 8,
    enabled = false,
    ingredients = 
    {
        PM.ingredient("pm-molten-framing", 12),
        PM.ingredient("pm-radiation-resistant-panelling", 32),
        PM.ingredient("refined-concrete", 25),
        PM.ingredient("pm-radiation-resistant-tubing", 40),
        PM.ingredient("pm-advanced-processing-unit", 10),
        PM.ingredient("pm-advanced-electric-engine-unit", 6),
        PM.ingredient("low-density-structure", 12),
    },
    results =
    {
        PM.product("pm-uranium-233-reactor"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-reverberatory-furnace",
    enabled = false,
    energy_required = 4,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("electric-furnace", 1),
        PM.ingredient("pm-corrosion-resistant-tubing", 12),
        PM.ingredient("pm-molten-framing", 16),
        PM.ingredient("processing-unit", 2),
        PM.ingredient("pm-heavy-lubricant", 2.5, "fluid"),
        PM.ingredient("pm-liquid-silicone", 2.5, "fluid")
    },
    results =
    {
        PM.product("pm-reverberatory-furnace"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-superconductive-substation",
    enabled = false,
    energy_required = 1.5,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("substation", 1),
        PM.ingredient("pm-superconducting-ReBCO", 2),
        PM.ingredient("refined-concrete", 5),
        PM.ingredient("pm-fluid-circuit", 3),
        PM.ingredient("pm-light-coolant", 2.5, "fluid")
    },
    results =
    {
        PM.product("pm-superconductive-substation"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-modular-locomotive",
    enabled = false,
    energy_required = 6,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("locomotive", 1),
        PM.ingredient("pm-advanced-electric-engine-unit", 2),
        PM.ingredient("pm-heavyweight-panelling", 16),
        PM.ingredient("pm-selenium-sulfur-battery", 4),
        PM.ingredient("processing-unit", 2),
        PM.ingredient("pm-liquid-silicone", 2, "fluid")
    },
    results =
    {
        PM.product("pm-modular-locomotive"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lithium-sulfur-accumulator",
    enabled = false,
    energy_required = 15,
    main_product = "pm-lithium-sulfur-accumulator",
    ingredients =
    {
        PM.ingredient("accumulator", 1),
        PM.ingredient("pm-lithium-sulfur-battery", 4),
        PM.ingredient("pm-heavyweight-panelling", 12),
        PM.ingredient("pm-gold-wire", 6)
    },
    results =
    {
        PM.product("pm-lithium-sulfur-accumulator"):amount(1):done(),
        PM.product("pm-vanadium-redox-battery"):amount(4):chance(0.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-selenium-sulfur-accumulator",
    enabled = false,
    energy_required = 15,
    main_product = "pm-selenium-sulfur-accumulator",
    ingredients =
    {
        PM.ingredient("pm-lithium-sulfur-accumulator", 1),
        PM.ingredient("pm-selenium-sulfur-battery", 4),
        PM.ingredient("pm-heavyweight-panelling", 12),
        PM.ingredient("pm-indium-wire", 6)
    },
    results =
    {
        PM.product("pm-selenium-sulfur-accumulator"):amount(1):done(),
        PM.product("pm-lithium-sulfur-battery"):amount(4):chance(0.75):done()
    }
  },
 {
    type = "recipe",
    name = "pm-heat-pipe-4",
    categories = {"crafting-with-fluid"},
    energy_required = 2,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-heat-pipe-3", 1),
      PM.ingredient("pm-gadolinium", 5),
      PM.ingredient("pm-stainless-steel-alloy", 15),
      PM.ingredient("pm-light-coolant", 2, "fluid")
    },
    results =
    {
      PM.product("pm-heat-pipe-4"):amount(2):done()
    }
  },
 {
    type = "recipe",
    name = "pm-omnireactor",
    energy_required = 20,
    enabled = false,
    ingredients =
    {
        PM.ingredient("pm-polonium-reactor", 1),
        PM.ingredient("pm-molten-salt-thorium-reactor", 1),
        PM.ingredient("pm-RTG", 1),
        PM.ingredient("pm-uranium-233-reactor", 1),
        PM.ingredient("refined-concrete", 75),
        PM.ingredient("pm-advanced-electric-engine-unit", 20),
        PM.ingredient("low-density-structure", 16),
        PM.ingredient("pm-high-density-structure", 16)
    },
    results =
    {
      PM.product("pm-heat-pipe-4"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-industrial-nuclear-reactor",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
        PM.ingredient("pm-assembling-machine-4", 1),
        PM.ingredient("pm-radiation-resistant-panelling", 25),
        PM.ingredient("pm-radiation-resistant-tubing", 25),
        PM.ingredient("refined-concrete", 50),
        PM.ingredient("low-density-structure", 5),
        PM.ingredient("pm-advanced-processing-unit", 6)
    },
    results = 
    {
        PM.product("pm-industrial-nuclear-reactor"):amount(1):done()
    }
  }
} --[[@as data.RecipePrototype[] ]])

data.raw["recipe"]["pipe-to-ground"].enabled = true
data.raw["recipe"]["pipe"].enabled = true


data.raw["recipe"]["transport-belt"].subgroup = "pm-belts"
data.raw["recipe"]["transport-belt"].order = "a"
data.raw["recipe"]["underground-belt"].subgroup = "pm-undergrounds"
data.raw["recipe"]["underground-belt"].order = "a"
data.raw["recipe"]["splitter"].subgroup = "pm-splitters"
data.raw["recipe"]["splitter"].order = "a"
data.raw["recipe"]["fast-transport-belt"].subgroup = "pm-belts"
data.raw["recipe"]["fast-transport-belt"].order = "b"
data.raw["recipe"]["fast-underground-belt"].subgroup = "pm-undergrounds"
data.raw["recipe"]["fast-underground-belt"].order = "b"
data.raw["recipe"]["fast-splitter"].subgroup = "pm-splitters"
data.raw["recipe"]["fast-splitter"].order = "b"
data.raw["recipe"]["express-transport-belt"].subgroup = "pm-belts"
data.raw["recipe"]["express-transport-belt"].order = "d"
data.raw["recipe"]["express-underground-belt"].subgroup = "pm-undergrounds"
data.raw["recipe"]["express-underground-belt"].order = "d"
data.raw["recipe"]["express-splitter"].subgroup = "pm-splitters"
data.raw["recipe"]["express-splitter"].order = "d"


