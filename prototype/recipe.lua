data:extend({

  {
    type = "recipe",
    name = "pm-hydrogen-fuel",
    energy_required = 1.5,
    categories = {"crafting-with-fluid"},
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-oxygen-gas", 30, "fluid"),
      PM.ingredient("iron-plate", 5)
    },
    results = 
    {
      PM.product("pm-hydrogen-fuel"):amount(2):done()
    },
  },
  {
    type = "recipe",
    name = "pm-carbon",
    categories = {"pm-crushing"},
    enabled = false,
    allow_productivity = true,
    crafting_machine_tint = 
    {
        primary = {0.3, 0.3, 0.3}
    },
    ingredients = {PM.ingredient("coal", 2)},
    energy_required = 2,
    results = 
    {
      PM.product("pm-carbon"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-gravel",
    energy_required = 4,
    allow_productivity = true,
    enabled = false,
    crafting_machine_tint = 
    {
        primary = {0.569, 0.565, 0.325}
    },
    ingredients =
    { 
      PM.ingredient("stone", 4)
    },
    categories = {"pm-crushing"},
    subgroup = "pm-glassing",
    order = "a",
    results =
    {
      PM.product("pm-gravel"):amount(6):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-sand",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/stone-to-sand.png",
    energy_required = 4,
    allow_productivity = true,
    enabled = false,
    crafting_machine_tint = 
    {
        primary = {0.831, 0.824, 0.337}
    },
    ingredients = 
    { 
      PM.ingredient("stone", 4)
    },
    categories = {"pm-crushing"},
    subgroup = "pm-glassing",
    order = "a",
    main_product = "pm-sand",
    results =
    {
      PM.product("pm-sand"):amount(8):done(),
      PM.product("pm-gravel"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-gravel-crushing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/gravel-to-sand.png",
    energy_required = 2,
    enabled = false,
    categories = {"pm-crushing"},
    crafting_machine_tint = 
    {
        primary = {0.71, 0.702, 0.337}
    },
    ingredients = 
    {
      PM.ingredient("pm-gravel", 2)
    },
    results = 
    {
      PM.product("pm-sand"):amount(4):done()
    }
  },

  {
    type = "recipe",
    name = "pm-electronic-breadboard",
    crafting_machine_tint =
    {
        primary = tints.electronic_breadboard,
        secondary = tints.electronic_breadboard,
        tertiary = tints.empty,
        quaternary = tints.empty
    },
    energy_required = 2,
    categories = {"crafting", "pm-circuit-boards"},
    allow_productivity = true,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-nickel-plate", 4),
    },
    results =
    {
      PM.product("pm-electronic-breadboard"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-electronic-integrated-circuits",
    energy_required = 0.25,
    allow_productivity = true,
    enabled = false,
    ingredients =
    {
      PM.ingredient("iron-plate", 1),
      PM.ingredient("copper-cable", 1),
    },
    results = 
    {
      PM.product("pm-electronic-integrated-circuits"):amount(3):done()
    }
  },

  -- green circuits are order "c" for pm-circuits

  {
    type = "recipe",
    name = "pm-fluid-breadboard",
    crafting_machine_tint = 
    {
        primary = tints.fluid_resistant_breadboard,
        secondary = tints.fluid_resistant_breadboard,
        tertiary = tints.empty,
        quaternary = tints.empty
    },
    energy_required = 3,
    categories = {"crafting", "pm-circuit-boards"},
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-electronic-breadboard", 1),
      PM.ingredient("pm-vulcanised-rubber", 2)
    },
    results =
    {
      PM.product("pm-fluid-breadboard"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-transistors",
    energy_required = 0.6,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("copper-cable", 2),
      PM.ingredient("pm-vulcanised-rubber", 1),
      PM.ingredient("pm-carbon", 5),
    },
    results = 
    {
      PM.product("pm-transistors"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-fluid-integrated-circuits",
    energy_required = 0.5,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-silver-plate", 1),
      PM.ingredient("pm-gold-wire", 2)
    },
    results =
    {
      PM.product("pm-fluid-integrated-circuits"):amount(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-fluid-circuit",
    crafting_machine_tint =
    {
      primary = tints.fluid_resistant_breadboard,
      secondary = {r = 0.5, g = 0.2, b = 0}
    },
    energy_required = 1.5,
    enabled = false,
    categories = {"pm-circuitry"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-fluid-breadboard", 1),
      PM.ingredient("pm-fluid-integrated-circuits", 3),
      PM.ingredient("pm-transistors", 5),
      PM.ingredient("pm-gold-wire", 3)
    },
    results =
    {
      PM.product("pm-fluid-circuit"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-circuit-breadboard",
    crafting_machine_tint = 
    {
        primary = tints.advanced_breadboard,
        secondary = tints.advanced_breadboard,
        tertiary = tints.empty,
        quaternary = tints.empty
    },
    energy_required = 6,
    categories = {"crafting", "pm-circuit-boards"},
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-platinum-plate", 2),
      PM.ingredient("pm-palladium-plate", 2),
      PM.ingredient("pm-fluid-breadboard", 1),
    },
    results = {
      PM.product("pm-advanced-circuit-breadboard"):amount(1):done()
    },
  },
  {
    type = "recipe",
    name = "pm-advanced-integrated-circuits",
    energy_required = 0.5,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-polyethylene-plastic", 1),
      PM.ingredient("pm-tungsten-plate", 2),
      PM.ingredient("pm-gold-wire", 3),
    },
    results = {
      PM.product("pm-advanced-integrated-circuits"):amount(3):done()
    }
  },

  {
    type = "recipe",
    name = "pm-processing-breadboard",
    crafting_machine_tint = 
    {
        primary = tints.processing_breadboard,
        secondary = tints.processing_breadboard,
        tertiary = tints.ferric_chloride,
        quaternary = tints.ferric_chloride
    },
    energy_required = 9,
    categories = {"crafting-with-fluid", "pm-circuit-boards"},
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-indium-plate", 3),
      PM.ingredient("pm-ferric-chloride", 10, "fluid"),
      PM.ingredient("pm-advanced-circuit-breadboard", 1),
      PM.ingredient("pm-cobalt-blue", 6)
    },
    results = {
      PM.product("pm-processing-breadboard"):amount(1):done()
    },
  },
  {
    type = "recipe",
    name = "pm-processing-integrated-circuits",
    energy_required = 1,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-titanium-plate", 4),
      PM.ingredient("pm-gallium-arsenide", 1),
      PM.ingredient("pm-germanium-ore", 2),
      PM.ingredient("pm-indium-wire", 3),
    },
    results =
    {
      PM.product("pm-processing-integrated-circuits"):amount(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-semiconductor",
    enabled = false,
    energy_required = 3,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-advanced-integrated-circuits", 3),
      PM.ingredient("pm-gold-plate", 6),
      PM.ingredient("pm-thallium-plate", 3),
      PM.ingredient("pm-nitric-acid", 6, "fluid")
    },
    results =
    {
      PM.product("pm-semiconductor"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-indium-wire",
    enabled = false,
    subgroup = "pm-wires",
    order = "da",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-indium-plate", 2)
    },
    results =
    {
      PM.product("pm-indium-wire"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-science-bottle",
    energy_required = 3,
    subgroup = "pm-glassing",
    order = "c",
    allow_productivity = true,
    ingredients = { PM.ingredient("pm-glass-pane", 4) },
    results = {
      PM.product("pm-science-bottle"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-air-filter",
    energy_required = 1.5,
    subgroup = "pm-air-filters-rnm",
    order = "a",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-carbon", 50),
      PM.ingredient("pm-nickel-plate", 4),
    },
    results = 
    {
      PM.product("pm-air-filter"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-rubber-air-filter",
    energy_required = 1,
    subgroup = "pm-air-filters-rnm",
    order = "ab",
    allow_productivity = true,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-glass-fibers", 5),
      PM.ingredient("pm-vulcanised-rubber", 4),
      PM.ingredient("steel-plate", 2)
    },
    results = 
    {
      PM.product("pm-air-filter"):amount(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-solder",
    energy_required = 3,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-solder-wire", 2),
      PM.ingredient("pm-solder-case", 1)
    },
    results =
    {
      PM.product("pm-solder"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-solder-case",
    energy_required = 3,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-polyethylene-plastic", 2),
      PM.ingredient("pm-silver-plate", 1)
    },
    results =
    {
      PM.product("pm-solder-case"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-acidic-water",
    categories = {"pm-acids"},
    enabled = false,
    crafting_machine_tint =
    {
      primary = { r = 0.98, g = 0.87, b = 0.09, a = 1 }, --main visible colour
      secondary = { r = 0, g = 0.4, b = 0, a = 1 }, --background visible colour
      tertiary = { r = 0.76, g = 0.89, b = 0.4, a = 0.5 }, -- smoke afteraffects
      quaternary = { r = 0.5, g = 0.8, b = 0.5, a = 1 } --smoke
    },
    energy_required = 2,
    ingredients =
    {
      PM.ingredient("sulfur", 2),
      PM.ingredient("water", 10, "fluid"),
    },
    results =
    {
      PM.product("pm-acidic-water", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-wood-strips",
    energy_required = 1,
    enabled = false,
    subgroup = "pm-greenhousing-rnm",
    order = "d",
    ingredients =
    {
      PM.ingredient("wood", 1)
    },
    results =
    {
      PM.product("pm-wood-strips"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-coke",
    enabled = false,
    energy_required = 2.4,
    categories = {"pm-coking"},
    subgroup = "pm-coke",
    order = "a",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("coal", 8), --2:1 ratio for the first recipe 
    },
    results =
    {
      PM.product("pm-coke"):amount(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-resin",
    energy_required = 2,
    subgroup = "pm-resin",
    categories = {"crafting-with-fluid"},
    order = "b",
    enabled = false,
    ingredients =
    {
      PM.ingredient("water", 75, "fluid"),
      PM.ingredient("pm-wood-strips", 10)
    },
    results =
    {
      PM.product("pm-resin", "fluid"):amount(25):done()
    }
  },
  {
    type = "recipe",
    name = "pm-rubber-resin",
    energy_required = 1,
    subgroup = "pm-resin",
    categories = {"pm-acids"},
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-resin", 50, "fluid"),
      PM.ingredient("pm-carbon", 10)
    },
    results =
    {
      PM.product("pm-rubber-resin", "fluid"):amount(50):done()
    }

  },
  {
    type = "recipe",
    name = "pm-pheonlic-resin",
    energy_required = 1,
    subgroup = "pm-resin",
    categories = {"pm-acids"},
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-resin", 50, "fluid"),
      PM.ingredient("pm-glass-fibers", 10)
    },
    results =
    {
      PM.product("pm-pheonlic-resin", "fluid"):amount(50):done()
    }

  },
  {
    type = "recipe",
    name = "pm-rubber",
    energy_required = 2,
    subgroup = "pm-resin",
    categories = {"pm-molding"},
    order = "e",
    enabled = false,
    always_show_products = true,
    ingredients =
    {
      PM.ingredient("pm-rubber-resin", 50, "fluid")
    },
    results =
    {
      PM.product("pm-rubber"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vulcanised-rubber",
    energy_required = 3,
    enabled = false,
    subgroup = "pm-resin",
    categories = {"pm-acids"},
    order = "f",
    main_product = "pm-vulcanised-rubber",
    ingredients =
    {
      PM.ingredient("pm-rubber", 5),
      PM.ingredient("sulfur", 2)
    },
    results =
    {
      PM.product("pm-vulcanised-rubber"):amount(5):done(),
      PM.product("pm-acidic-water", "fluid"):amount(5, 8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-basic-motor",
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("iron-stick", 1),
      PM.ingredient("pm-nickel-plate", 2)
    },
    results = {
      PM.product("pm-basic-motor"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-brass-cog",
    energy_required = 1,
    subgroup = "pm-gears",
    order = "ba",
    enabled = false,
    allow_productivity = true,
    ingredients = { PM.ingredient("pm-brass-plate", 2) },
    results = {
      PM.product("pm-brass-cog"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-gold-wire",
    energy_required = 0.5,
    subgroup = "pm-wires",
    order = "ba",
    enabled = false,
    allow_productivity = true,
    ingredients = { PM.ingredient("pm-gold-plate", 1) },
    results =
    {
      PM.product("pm-gold-wire"):amount(2):done()
    }
  },

  {
    type = "recipe",
    name = "pm-glass-fibers",
    subgroup = "pm-glassing",
    order = "d",
    enabled = false,
    energy_required = 1,
    main_product = "pm-glass-fibers",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 1)
    },
    results =
    {
      PM.product("pm-glass-fibers"):amount(5):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-fiberoptic-cable",
    enabled = false,
    energy_required = 4,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-wires",
    order = "ca",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-gold-wire", 2),
      PM.ingredient("pm-glass-fibers", 20),
      PM.ingredient("pm-pheonlic-resin", 10, "fluid")
    },
    results =
    {
      PM.product("pm-fiberoptic-cable"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-solder-wire",
    energy_required = 1.5,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-solder-plate", 1)
    },
    results =
    {
      PM.product("pm-solder-wire"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-solar-cell",
    energy_required = 5,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-cadnium-plate", 2),
      PM.ingredient("pm-glass-pane", 4),
      PM.ingredient("pm-gold-wire", 3),
      PM.ingredient("pm-solid-lubricant", 4)
    },
    results =
    {
      PM.product("pm-solar-cell"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-heavy-lube-solar-cell",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/solar-cell.png",
        icon_size = 128,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/heavy-lubricant.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    energy_required = 4,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-lubricant",
    order = "e",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-cadnium-plate", 2),
      PM.ingredient("pm-glass-pane", 4),
      PM.ingredient("pm-gold-wire", 3),
      PM.ingredient("pm-heavy-lubricant", 2, "fluid"),
    },
    results =
    {
      PM.product("pm-solar-cell"):amount(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-gallium-nitride",
    energy_required = (5 / 0.75) / 2,
    categories = {"chemistry"},
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-ammonia-gas", 4, "fluid"),
      PM.ingredient("pm-liquid-gallium", 10, "fluid")
    },
    results =
    {
      PM.product("pm-gallium-nitride"):amount(6):done()
    }
  },
  {
    type = "recipe",
    name = "pm-gallium-arsenide",
    energy_required = (5 / 0.75) / 2,
    categories = {"pm-coldening"},
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-arsenic-ore", 4),
      PM.ingredient("pm-liquid-gallium", 10, "fluid")
    },
    results =
    {
      PM.product("pm-gallium-arsenide"):amount(6):done()
    }
  },
  {
    type = "recipe",
    name = "pm-aluminium-gallium-indium-phosphide",
    energy_required = (5 / 0.75) / 2,
    categories = {"pm-crystallisation"},
    enabled = false,
    main_product = "pm-aluminium-gallium-indium-phosphide",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-gallium-arsenide", 1),
      PM.ingredient("pm-phosphoric-acid", 10, "fluid"),
      PM.ingredient("pm-indium-plate", 5),
      PM.ingredient("pm-aluminium-plate", 5)
    },
    results =
    {
      PM.product("pm-aluminium-gallium-indium-phosphide"):amount(6):done(),
      PM.product("pm-gallium-arsenide"):amount(1):chance(0.6):done()
    }
  },
  {
    type = "recipe",
    name = "pm-speed-module-light",
    energy_required = 5,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 12),
      PM.ingredient("pm-gold-wire", 15),
      PM.ingredient("pm-gallium-nitride", 3),
    },
    results =
    {
      PM.product("pm-speed-module-light"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-efficiency-module-light",
    energy_required = 5,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 12),
      PM.ingredient("pm-gold-wire", 15),
      PM.ingredient("pm-gallium-arsenide", 3),
    },
    results =
    {
      PM.product("pm-efficiency-module-light"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-productivity-module-light",
    energy_required = 5,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 12),
      PM.ingredient("pm-gold-wire", 15),
      PM.ingredient("pm-aluminium-gallium-indium-phosphide", 3),
    },
    results =
    {
      PM.product("pm-productivity-module-light"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-module-case",
    energy_required = 5,
    enabled = false,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-helium-gas", 40, "fluid"),
      PM.ingredient("pm-platinum-plate", 4),
      PM.ingredient("pm-vulcanised-rubber", 4),
      PM.ingredient("pm-lightweight-panelling", 6),
    },
    results =
    {
      PM.product("pm-module-case"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-water-vapour-condensing",
    categories = {"pm-acids"},
    subgroup = "pm-acidic-water",
    order = "g",
    allow_decomposition = false,
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-water-vapour", 5, "fluid")
    },
    results =
    {
      PM.product("water", "fluid"):amount(10):done()
    }
  },

  {
    type = "recipe",
    name = "pm-trace-acetonitrile",
    energy_required = 8,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-acetonitrile-rnm",
    order = "a",
    main_product = "pm-trace-acetonitrile",
    ingredients =
    {
      PM.ingredient("pm-ammonia-gas", 20, "fluid"),
      PM.ingredient("pm-palladium-catalyst", 1),
    },
    results =
    {
      PM.product("pm-palladium-catalyst"):amount(1):chance(0.1, 1):catalyst(1):done(),
      PM.product("pm-catalyst-container"):amount(1):chance(0, 0.1):catalyst(1):done(),
      PM.product("pm-trace-acetonitrile", "fluid"):amount(10):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-trace-acetonitrile-looping",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/recipes/trace-acetonitrile-looping.png",
    energy_required = 24,
    categories = {"pm-washing"},
    subgroup = "pm-acetonitrile-rnm",
    order = "b",
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-trace-acetonitrile", 40, "fluid"),
    },
    results =
    {
      PM.product("pm-acetonitrile", "fluid"):amount(10):done(),
      PM.product("pm-trace-acetonitrile", "fluid"):amount(20):done()
    }
  },
  {
    type = "recipe",
    name = "pm-acetonitrile-to-phosphoramidite",
    energy_required = 4,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-acetonitrile-rnm",
    order = "c",
    main_product = "pm-phosphoramidite",
    ingredients =
    {
      PM.ingredient("pm-acetonitrile", 10, "fluid"),
      PM.ingredient("pm-oxygen-gas", 20, "fluid"),
      PM.ingredient("pm-red-phosphorus", 6),
      PM.ingredient("pm-carbon", 6)
    },
    results =
    {
      PM.product("pm-phosphoramidite", "fluid"):amount(2.4):done(),
      PM.product("pm-trace-acetonitrile", "fluid"):amount(2, 8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-myostatin-structuring",
    energy_required = 12,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-myostatin-rnm",
    order = "a",
    main_product = "pm-common-myostatin",
    ingredients =
    {
      PM.ingredient("pm-benzene", 25, "fluid"),
      PM.ingredient("pm-vanadium-oxide-catalyst", 5)
    },
    results =
    {
      PM.product("pm-common-myostatin", "fluid"):amount(10):done(),
      PM.product("pm-vanadium-oxide-catalyst"):amount(5):chance(0.2, 1):done(),
      PM.product("pm-catalyst-container"):amount(5):chance(0, 0.2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-myostatin-fixing",
    energy_required = 4,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-myostatin-rnm",
    order = "b",
    ingredients =
    {
      PM.ingredient("pm-broken-myostatin", 10, "fluid"),
    },
    results =
    {
      PM.product("pm-benzene", "fluid"):amount(40):done()
    }
  },
  {
    type = "recipe",
    name = "pm-myostatin-oxygenation",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/recipes/myostatin-oxygenation.png",
    energy_required = 6,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-myostatin-rnm",
    order = "c",
    ingredients =
    {
      PM.ingredient("pm-common-myostatin", 10, "fluid"),
      PM.ingredient("pm-oxygen-gas", 24, "fluid")
    },
    results =
    {
      PM.product("pm-rare-myostatin", "fluid"):amount(10):chance(0.4):done(),
      PM.product("pm-broken-myostatin", "fluid"):amount(4):chance(0.4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-myostatin-nitrogenation",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/recipes/myostatin-nitrogenation.png",
    energy_required = 3,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-myostatin-rnm",
    order = "d",
    ingredients =
    {
      PM.ingredient("pm-rare-myostatin", 10, "fluid"),
      PM.ingredient("pm-nitrogen-gas", 24, "fluid"),
    },
    results =
    {
      PM.product("pm-legendary-myostatin", "fluid"):amount(10):chance(0.4):done(),
      PM.product("pm-broken-myostatin", "fluid"):amount(4):chance(0.4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-iron-sulfur-cluster",
    enabled = false,
    energy_required = 12,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-CISD2-rnm",
    order = "a",
    main_product = "pm-iron-sulfur-cluster",
    ingredients =
    {
      PM.ingredient("iron-plate", 5),
      PM.ingredient("sulfuric-acid", 20, "fluid")
    },
    results =
    {
      PM.product("pm-iron-sulfur-cluster"):amount(1):done(),
      PM.product("sulfur"):amount(1, 3):chance(0.24):done()
    }
  },
  {
    type = "recipe",
    name = "pm-CISD2",
    enabled = false,
    categories = {"chemistry"},
    energy_required = 4,
    subgroup = "pm-CISD2-rnm",
    order = "b",
    main_product = "pm-CISD2",
    ingredients =
    {
      PM.ingredient("pm-iron-sulfur-cluster", 2),
      PM.ingredient("pm-zinc-plate", 8),
      PM.ingredient("pm-benzene", 20, "fluid")
    },
    results =
    {
      PM.product("pm-CISD2", "fluid"):amount(4):done(),
      PM.product("pm-zinc-plate"):amount(2, 4):chance(0.45):done(),
      PM.product("pm-ferrum"):amount(3):chance(0.4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-heavy-lube-electric-engine-unit",
    icon_size = 64,
    icons = 
    {
      {
        icon = "__base__/graphics/icons/electric-engine-unit.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/heavy-lubricant.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    energy_required = 8,
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-lubricant",
    order = "g",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-heavy-lubricant", 6, "fluid"),
      PM.ingredient("pm-gold-wire", 6),
      PM.ingredient("engine-unit", 1),
      PM.ingredient("advanced-circuit", 2),
      PM.ingredient("pm-kasethal-plate", 4)
    },
    results =
    {
      PM.product("electric-engine-unit"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-basic-fluid-circuit",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/green-circuit-dipping.png",
    enabled = false,
    energy_required = 2.25,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-circuits",
    order = "fa",
    ingredients =
    {
      PM.ingredient("pm-gold-wire", 3),
      PM.ingredient("electronic-circuit", 5),
      PM.ingredient("pm-resin", 20, "fluid")
    },
    results =
    {
      PM.product("pm-fluid-circuit"):amount(1, 3):chance(0.4):done(),
      PM.product("electronic-circuit"):amount(1, 3):chance(0.7):done(),
      PM.product("copper-cable"):amount(2):chance(0.2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-flux-container",
    energy_required = 1.5,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-polyethylene-plastic", 4),
    },
    results = {
      PM.product("pm-flux-container"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-filled-flux-container",
    energy_required = 3,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-flux-container", 1),
      PM.ingredient("pm-sand", 4),
      PM.ingredient("pm-coke", 2),
      PM.ingredient("pm-flourine", 2)
    },
    results = 
    {
      PM.product("pm-filled-flux-container"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ethylene-glycol",
    enabled = false,
    energy_required = 4,
    categories = {"chemistry"},
    subgroup = "pm-coolant",
    order = "a",
    main_product = "pm-ethylene-glycol",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-ethylene-gas", 12, "fluid"),
      PM.ingredient("water", 24, "fluid"),
      PM.ingredient("pm-palladium-catalyst", 1)
    },
    results =
    {
      PM.product("pm-palladium-catalyst"):amount(1):chance(0.15, 1):catalyst(1):done(),
      PM.product("pm-catalyst-container"):amount(1):chance(0, 0.15):catalyst(1):done(),
      PM.product("pm-ethylene-glycol", "fluid"):amount(10):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-solar-panel-equipment-2",
    energy_required = 20,
    enabled = false,
    subgroup = "pm-modular-power",
    order = "b",
    ingredients =
    {
      PM.ingredient("pm-gallium-arsenide", 2),
      PM.ingredient("solar-panel-equipment", 1),
      PM.ingredient("pm-lightweight-panelling", 10),
      PM.ingredient("processing-unit", 8)
    },
    results =
    {
      PM.product("pm-solar-panel-equipment-2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-solar-panel-equipment-3",
    energy_required = 30,
    enabled = false,
    subgroup = "pm-modular-power",
    order = "c",
    ingredients =
    {
      PM.ingredient("pm-gallium-arsenide", 4),
      PM.ingredient("pm-solar-panel-equipment-2", 1),
      PM.ingredient("low-density-structure", 5),
      PM.ingredient("processing-unit", 8)
    },
    results =
    {
      PM.product("pm-solar-panel-equipment-3"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sand-creosote",
    enabled = false,
    energy_required = 2,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-zirconium-tm",
    order = "e",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-seawater", 100, "fluid"),
      PM.ingredient("pm-sand", 10),
      PM.ingredient("wood", 4)
    },
    results =
    {
      PM.product("pm-creosote", "fluid"):amount(40):done()
    }
  },
  {
    type = "recipe",
    name = "pm-bitumen-creosote",
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-zirconium-tm",
    order = "f",
    energy_required = 1,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-seawater", 100, "fluid"),
      PM.ingredient("pm-bitumen", 5),
      PM.ingredient("wood", 2)
    },
    results =
    {
      PM.product("pm-creosote", "fluid"):amount(40):done()
    }
  },
  {
    type = "recipe",
    name = "pm-crucible",
    enabled = false,
    energy_required = 2.25,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
      PM.ingredient("pm-aluminium-plate", 4),
      PM.ingredient("pm-zirconia", 3),
      PM.ingredient("pm-creosote", 10, "fluid")
    },
    results =
    {
      PM.product("pm-crucible"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-copper-zinc-aluminium-catalyst",
    energy_required = 3,
    enabled = false,
    ingredients =
    {
      PM.ingredient("copper-plate", 2),
      PM.ingredient("pm-zinc-plate", 2),
      PM.ingredient("pm-aluminium-plate", 2),
      PM.ingredient("pm-catalyst-container", 2),
    },
    results =
    {
      PM.product("pm-copper-zinc-aluminium-catalyst"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-methanol",
    energy_required = 3,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-plastics",
    order = "g",
    main_product = "pm-methanol",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-carbon-monoxide", 10, "fluid"),
      PM.ingredient("pm-hydrogen-gas", 30, "fluid"),
      PM.ingredient("pm-copper-zinc-aluminium-catalyst", 1)
    },
    results =
    {
      PM.product("pm-methanol", "fluid"):amount(10):done(),
      PM.product("water", "fluid"):amount(10):done(),
      PM.product("pm-copper-zinc-aluminium-catalyst"):amount(1):chance(0.05, 1):catalyst(1):done(),
      PM.product("pm-catalyst-container"):amount(1):chance(0, 0.05):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-methyl-methacrylate",
    energy_required = 6,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-plastics",
    order = "h",
    main_product = "pm-methyl-methacrylate",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-methanol", 20, "fluid"),
      PM.ingredient("sulfuric-acid", 4, "fluid"),
      PM.ingredient("pm-palladium-catalyst", 1)
    },
    results =
    {
      PM.product("pm-methyl-methacrylate", "fluid"):amount(15):done(),
      PM.product("pm-palladium-catalyst"):amount(1):chance(0.2, 1):catalyst(1):done(),
      PM.product("pm-catalyst-container"):amount(1):chance(0, 0.2):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-polymethyl-methacrylate",
    energy_required = 3,
    enabled = false,
    categories = {"chemistry"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-plastic-pellets", 5),
      PM.ingredient("pm-methyl-methacrylate", 20, "fluid"),
    },
    results =
    {
      PM.product("pm-polymethyl-methacrylate"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-bromide-polymethyl-methacrylate-plastic",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/polymethyl-methacrylate-plastic.png",
        icon_size = 64,
        scale = 0.5
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/vinyl-bromide.png",
        icon_size = 64,
        scale = 1.25
      },
    },
    energy_required = 3,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-plastics",
    order = "ia",
    main_product = "pm-polymethyl-methacrylate",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-plastic-pellets", 8),
      PM.ingredient("pm-methyl-methacrylate", 20, "fluid"),
      PM.ingredient("pm-vinyl-bromide", 10, "fluid")
    },
    results =
    {
      PM.product("pm-polymethyl-methacrylate"):amount(4):done(),
      PM.product("pm-hydrogen-gas", "fluid"):amount(5):chance(0.5):done()
    }
  },

  {
    type = "recipe",
    name = "pm-chloronated-solution",
    enabled = false,
    energy_reqiured = 1,
    categories = {"chemistry"},
    main_product = "pm-chloronated-solution",
    ingredients =
    {
      PM.ingredient("pm-methyl-chloride", 10, "fluid"),
      PM.ingredient("pm-chlorine", 20, "fluid")
    },
    results =
    {
      PM.product("pm-hydrochloric-acid", "fluid"):amount(2, 5):done(),
      PM.product("pm-chloronated-solution", "fluid"):amount(12):done()
    }
  },
  {
    type = "recipe",
    name = "pm-chloronated-solution-seperation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/chloronated-solution-seperation.png",
    enabled = false,
    energy_required = 2,
    categories = {"pm-electrolysis"},
    subgroup = "pm-PTFE-plastic",
    order = "c",
    ingredients =
    {
      PM.ingredient("pm-chloronated-solution", 12, "fluid"),
      PM.ingredient("pm-vanadium-oxide-catalyst", 1)
    },
    results =
    {
      PM.product("pm-chloroform", "fluid"):amount(7.5, 10):done(),
      PM.product("pm-carbon-tetrachloride", "fluid"):amount(3, 8):done(),
      PM.product("pm-vanadium-oxide-catalyst"):amount(1):chance(0.15, 1):catalyst(1):done(),
      PM.product("pm-catalyst-container"):amount(1):chance(0, 0.15):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-tetrafluoroethylene",
    energy_required = 6,
    enabled = false,
    categories = {"pm-acids"},
    main_product = "pm-tetrafluoroethylene",
    ingredients =
    {
      PM.ingredient("pm-chloroform", 24, "fluid"),
      PM.ingredient("pm-hydroflouric-acid", 20, "fluid")
    },
    results =
    {
      PM.product("pm-tetrafluoroethylene", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-polytetrafluoroethylene",
    energy_required = 9,
    enabled = false,
    categories = {"chemistry"},
    ingredients =
    {
      PM.ingredient("pm-tetrafluoroethylene", 5, "fluid"),
      PM.ingredient("pm-vinyl-bromide", 10, "fluid")
    },
    results =
    {
      PM.product("pm-polytetrafluoroethylene"):amount(2):done()
    }
  },

  {
    type = "recipe",
    name = "pm-plaster-of-nauvis",
    enabled = false,
    energy_required = 4,
    categories = {"chemistry"},
    subgroup = "pm-plastic-science-process",
    order = "a",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-calcium-sulfate", 8),
      PM.ingredient("pm-resin", 20, "fluid"),
      PM.ingredient("water", 40, "fluid"),
    },
    results =
    {
      PM.product("pm-plaster-of-nauvis", "fluid"):amount(20):done()
    }
  },
  {
    type = "recipe",
    name = "pm-plastic-science-mold",
    energy_required = 2,
    categories = {"pm-molding"},
    subgroup = "pm-plastic-science-process",
    order = "b",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-plaster-of-nauvis", 10, "fluid")
    },
    results =
    {
      PM.product("pm-plastic-science-mold"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-filled-plastic-science-mold",
    energy_required = 1,
    enabled = false,
    categories = {"pm-advanced-molding"},
    subgroup = "pm-plastic-science-process",
    order = "c",
    ingredients =
    {
      PM.ingredient("pm-plastic-science-mold", 1),
      PM.ingredient("pm-polymethyl-methacrylate", 4)
    },
    results =
    {
      PM.product("pm-filled-plastic-science-mold"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-plastic-science-bottle",
    subgroup = "pm-plastic-science-process",
    order = "c",
    enabled = false,
    energy_required = 3,
    main_product = "pm-plastic-science-bottle",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-science-bottle", 1),
      PM.catalyst_ingredient("pm-filled-plastic-science-mold", 1, 1)
    },
    results =
    {
      PM.product("pm-plastic-science-bottle"):amount(1):done(),
      PM.product("pm-plastic-science-mold"):amount(1):chance(0.66):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ferrum-ferric-chloride",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/ferric-chloride.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ferrum.png",
        icon_size = 64,
      },
    },
    enabled = false,
    energy_required = 3,
    categories = {"pm-acids"},
    subgroup = "pm-processing-units",
    ingredients =
    {
      PM.ingredient("pm-ferrum", 4),
      PM.ingredient("pm-chlorine", 20, "fluid")
    },
    results =
    {
      PM.product("pm-ferric-chloride", "fluid"):amount(20):done()
    }
  },
  {
    type = "recipe",
    name = "pm-metal-ferric-chloride",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/ferric-chloride.png",
        icon_size = 64,
      },
      {
        icon = "__base__/graphics/icons/iron-plate.png",
        icon_size = 64,
      },
    },
    enabled = false,
    energy_required = 3,
    categories = {"pm-acids"},
    subgroup = "pm-processing-units",
    ingredients =
    {
      PM.ingredient("iron-plate", 4),
      PM.ingredient("pm-chlorine", 10, "fluid")
    },
    results =
    {
      PM.product("pm-ferric-chloride", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-better-transistors",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/recipes/better-transistors.png",
    enabled = false,
    subgroup = "pm-processing-units",
    order = "ba",
    energy_required = 3,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-gallium-arsenide", 4),
      PM.ingredient("pm-polyethylene-plastic", 6),
      PM.ingredient("pm-indium-wire", 8)
    },
    results =
    {
      PM.product("pm-transistors"):amount(25):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ammonium-chloride",
    enabled = false,
    energy_required = 3,
    categories = {"chemistry"},
    subgroup = "pm-platinum-tm",
    order = "ca",
    ingredients =
    {
      PM.ingredient("pm-ammonia-gas", 10, "fluid"),
      PM.ingredient("pm-hydrochloric-acid", 20, "fluid")
    },
    results =
    {
      PM.product("pm-ammonium-chloride"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-better-air-filter",
    subgroup = "pm-air-filters-rnm",
    order = "b",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-platinum-plate", 3),
      PM.ingredient("pm-gold-plate", 3),
      PM.ingredient("pm-polyethylene-plastic", 4),
      PM.ingredient("pm-stainless-steel-alloy", 2),
    },
    results =
    {
      PM.product("pm-air-filter"):amount(8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-seed-crystal",
    categories = {"crafting-with-fluid"},
    enabled = false,
    energy_required = 20,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-ammonium-chloride", 20),
      PM.ingredient("pm-argon-gas", 40, "fluid"),
      PM.ingredient("pm-heavyweight-framing", 12),
    },
    results =
    {
      PM.product("pm-seed-crystal"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-empty-reactor-cell",
    enabled = false,
    energy_required = 20,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 20),
      PM.ingredient("pm-lead-plate", 10),
      PM.ingredient("pm-zirconia", 12)
    },
    results =
    {
      PM.product("pm-empty-reactor-cell"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-speed-module-4",
    enabled = false,
    energy_required = 30,
    subgroup = "pm-speed",
    order = "d",
    ingredients =
    {
      PM.ingredient("pm-cobalt-blue", 5),
      PM.ingredient("speed-module", 1),
      PM.ingredient("pm-advanced-speed-module-light", 1),
      PM.ingredient("advanced-circuit", 8),
      PM.ingredient("processing-unit", 8)
    },
    results =
    {
      PM.product("pm-speed-module-4"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-efficiency-module-4",
    enabled = false,
    energy_required = 30,
    subgroup = "pm-efficiency",
    order = "d",
    ingredients =
    {
      PM.ingredient("pm-chrome-green", 5),
      PM.ingredient("efficiency-module", 1),
      PM.ingredient("pm-advanced-efficiency-module-light", 1),
      PM.ingredient("advanced-circuit", 8),
      PM.ingredient("processing-unit", 8)
    },
    results =
    {
      PM.product("pm-efficiency-module-4"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-productivity-module-4",
    enabled = false,
    energy_required = 30,
    subgroup = "pm-productivity",
    order = "d",
    ingredients =
    {
      PM.ingredient("pm-cadnium-red", 5),
      PM.ingredient("productivity-module", 1),
      PM.ingredient("pm-advanced-productivity-module-light", 1),
      PM.ingredient("advanced-circuit", 8),
      PM.ingredient("processing-unit", 8)
    },
    results =
    {
      PM.product("pm-productivity-module-4"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-high-density-magazine",
    enabled = false,
    subgroup = "ammo",
    order = "a[basic-clips]-c",
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("piercing-rounds-magazine", 1),
      PM.ingredient("pm-lead-plate", 3),
      PM.ingredient("pm-gunpowder", 2),
      PM.ingredient("pm-polyethylene-plastic", 2)
    },
    results =
    {
      PM.product("pm-high-density-magazine"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vacuum-tube",
    enabled = false,
    energy_required = 7,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-platinum-plate", 4),
      PM.ingredient("pm-nickel-plate", 4),
      PM.ingredient("pm-glass-pane", 8),
      PM.ingredient("pm-vacuum-tube-getter", 1)
    },
    results =
    {
      PM.product("pm-vacuum-tube"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vacuum-tube-getter",
    enabled = false,
    categories = {"crafting-with-fluid"},
    energy_required = 7,
    allow_productivity = true,
    main_product = "pm-vacuum-tube-getter",
    ingredients = 
    {
      PM.ingredient("pm-caesium-glass-ampule", 1),
      PM.ingredient("pm-rubidium", 1),
      PM.ingredient("pm-tungsten-plate", 6),
      PM.ingredient("pm-zirconia", 4)
    },
    results =
    {
      PM.product("pm-vacuum-tube-getter"):amount(1):done(),
      PM.product("pm-empty-glass-ampule"):amount(1):chance(0.8):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-CRT",
    enabled = false,
    energy_required = 28,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-CRT-screen", 1),
      PM.ingredient("pm-CRT-framing", 1),
      PM.ingredient("pm-aluminium-plate", 6)
    },
    results =
    {
      PM.product("pm-CRT"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-CRT-framing",
    enabled = false,
    energy_required = 14,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-vacuum-tube", 2),
      PM.ingredient("advanced-circuit", 4),
      PM.ingredient("pm-cadnium-plate", 6),
      PM.ingredient("pm-corrosion-resistant-tubing", 8),
      PM.ingredient("pm-indium-wire", 6)
    },
    results =
    {
      PM.product("pm-CRT-framing"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-CRT-screen",
    enabled = false,
    energy_required = 14,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-polyethylene-plastic", 4),
      PM.ingredient("pm-strontium-glass", 4),
      PM.ingredient("pm-nickel-plate", 6)
    },
    results =
    {
      PM.product("pm-CRT-screen"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-genevas-neglection-magazine",
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "ammo",
    order = "a[basic-clips]-ca",
    energy_required = 2,
    ingredients =
    {
      PM.ingredient("pm-phosgene", 10, "fluid"),
      PM.ingredient("piercing-rounds-magazine", 1),
      PM.ingredient("pm-thallium-plate", 4),
      PM.ingredient("pm-flourine", 6),
      PM.ingredient("pm-polyethylene-plastic", 2)
    },
    results =
    {
      PM.product("pm-genevas-neglection-magazine"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-phosgene",
    enabled = false,
    energy_required = 1,
    categories = {"pm-moltening"},
    subgroup = "pm-chlorine-rnm",
    order = "x",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-carbon-monoxide", 10, "fluid"),
      PM.ingredient("pm-chlorine", 20, "fluid"),
      PM.ingredient("pm-carbon", 5)
    },
    results =
    {
      PM.product("pm-phosgene", "fluid"):amount(20):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lithium-logistic-robot",
    enabled = false,
    main_product = "pm-lithium-logistic-robot",
    ingredients =
    {
      PM.ingredient("logistic-robot", 1),
      PM.ingredient("processing-unit", 2),
      PM.ingredient("pm-lithium-ion-battery", 2)
    },
    results =
    {
      PM.product("pm-lithium-logistic-robot"):amount(1):done(),
      PM.product("pm-vanadium-redox-battery"):amount(1, 2):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lithium-construction-robot",
    enabled = false,
    main_product = "pm-lithium-construction-robot",
    ingredients =
    {
      PM.ingredient("construction-robot", 1),
      PM.ingredient("processing-unit", 2),
      PM.ingredient("pm-lithium-ion-battery", 2)
    },
    results =
    {
      PM.product("pm-lithium-construction-robot"):amount(1):done(),
      PM.product("pm-vanadium-redox-battery"):amount(1, 2):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-air-filter",
    categories = {"advanced-crafting"},
    subgroup = "pm-air-filters-rnm",
    order = "c",
    enabled = false,
    energy_required = 4,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-air-filter", 2),
      PM.ingredient("pm-lithium-bromide", 6),
      PM.ingredient("pm-gold-plate", 4),
      PM.ingredient("pm-silver-plate", 4)
    },
    results =
    {
      PM.product("pm-advanced-air-filter"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-trace-gas-air-filter",
    categories = {"advanced-crafting"},
    subgroup = "pm-trace-gas-rnm",
    order = "b",
    energy_required = 4,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-advanced-air-filter", 1),
      PM.ingredient("pm-calcium-ore", 3),
      PM.ingredient("pm-iodine", 2),
      PM.ingredient("pm-lightweight-framing", 3)
    },
    results =
    {
      PM.product("pm-advanced-trace-gas-air-filter"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-travelling-wave-amplifier-tube",
    energy_required = 10,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-vacuum-tube", 1),
      PM.ingredient("pm-glass-pane", 8),
      PM.ingredient("copper-cable", 10)
    },
    results =
    {
      PM.product("pm-travelling-wave-amplifier-tube"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-science-bottle",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/science-bottle.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
    },
    energy_required = 1.5,
    enabled = false,
    allow_productivity = true,
    subgroup = "pm-borosilicate-glassing",
    order = "c",
    ingredients =
    {
      PM.ingredient("pm-borosilicate-glass", 4)
    },
    results =
    {
      PM.product("pm-science-bottle"):amount(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sodium-grenade",
    enabled = false,
    energy_required = 2,
    categories = {"crafting-with-fluid"},
    ingredients = 
    {
      PM.ingredient("pm-sodium", 6),
      PM.ingredient("water", 10, "fluid"),
      PM.ingredient("pm-basic-panelling", 4)
    },
    results = 
    {
      PM.product("pm-sodium-grenade"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-high-density-shotgun-shell",
    enabled = false,
    subgroup = "pm-shotgun-ammo",
    order = "c",
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("piercing-shotgun-shell", 1),
      PM.ingredient("pm-bismuth-ore", 4),
      PM.ingredient("pm-tungsten-plate", 2),
      PM.ingredient("pm-gunpowder", 3),
      PM.ingredient("pm-polyethylene-plastic", 2)
    },
    results =
    {
      PM.product("pm-high-density-shotgun-shell"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-genevas-neglection-shotgun-shell",
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-shotgun-ammo",
    order = "d",
    energy_required = 2,
    ingredients =
    {
      PM.ingredient("pm-phosgene", 10, "fluid"),
      PM.ingredient("piercing-shotgun-shell", 1),
      PM.ingredient("pm-thallium-plate", 6),
      PM.ingredient("pm-gunpowder", 2),
      PM.ingredient("pm-polyethylene-plastic", 2)
    },
    results =
    {
      PM.product("pm-genevas-neglection-shotgun-shell"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-shotgun-slug",
    enabled = false,
    subgroup = "pm-shotgun-ammo",
    order = "aa",
    energy_required = 2.5,
    ingredients = 
    {
      PM.ingredient("copper-plate", 3),
      PM.ingredient("pm-gold-plate", 2)
    },
    results = 
    {
      PM.product("pm-shotgun-slug"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-heavy-piercing-shotgun-slug",
    enabled = false,
    subgroup = "pm-shotgun-ammo",
    order = "ba",
    energy_required = 5,
    ingredients = 
    {
      PM.ingredient("pm-shotgun-slug", 2),
      PM.ingredient("pm-nickel-plate", 4),
      PM.ingredient("pm-vulcanised-rubber", 2)
    },
    results = 
    {
      PM.product("pm-heavy-piercing-shotgun-slug"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-high-density-shotgun-slug",
    enabled = false,
    subgroup = "pm-shotgun-ammo",
    order = "ca",
    energy_required = 7,
    ingredients =
    {
      PM.ingredient("pm-heavy-piercing-shotgun-slug", 1),
      PM.ingredient("pm-lead-plate", 2),
      PM.ingredient("pm-tungsten-plate", 6),
      PM.ingredient("pm-gunpowder", 4),
      PM.ingredient("pm-polyethylene-plastic", 4)
    },
    results =
    {
      PM.product("pm-high-density-shotgun-slug"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-genevas-neglection-shotgun-slug",
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-shotgun-ammo",
    order = "da",
    energy_required = 7,
    ingredients =
    {
      PM.ingredient("pm-phosgene", 20, "fluid"),
      PM.ingredient("pm-heavy-piercing-shotgun-slug", 1),
      PM.ingredient("pm-thallium-plate", 6),
      PM.ingredient("pm-gunpowder", 4),
      PM.ingredient("pm-polyethylene-plastic", 4)
    },
    results =
    {
      PM.product("pm-genevas-neglection-shotgun-slug"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-empty-fuel-rod",
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-fuel-rods",
    order = "a",
    energy_required = 10,
    ingredients = 
    {
      PM.ingredient("pm-boron", 25, "fluid"),
      PM.ingredient("pm-zircon", 10),
      PM.ingredient("pm-indium-wire", 5),
      PM.ingredient("processing-unit", 5),
      PM.ingredient("pm-radiation-resistant-panelling", 12)
    },
    results = 
    {
      PM.product("pm-empty-fuel-rod"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-spent-fuel-rod-reprocessing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/spent-fuel-rod-reprocessing.png",
    enabled = false,
    energy_required = 10,
    categories = {"pm-advanced-crafting-with-fluid"},
    subgroup = "pm-fuel-rods",
    order = "b",
    ingredients =
    {
      PM.ingredient("pm-spent-fuel-rod", 2),
      PM.ingredient("pm-boron", 7.5, "fluid")
    },
    results =
    {
      PM.product("pm-empty-fuel-rod"):amount(1, 2):done(),
      PM.product("pm-helium-gas", "fluid"):amount(3, 6):done(),
      PM.product("pm-carbon-dioxide-gas", "fluid"):amount(5, 9):chance(0.67):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lithium-sulfur-battery-equipment",
    subgroup = "pm-modular-storage",
    order = "c",
    enabled = false,
    energy_required = 12.5,
    ingredients = 
    {
      PM.ingredient("pm-lithium-sulfur-battery", 4),
      PM.ingredient("pm-fluid-circuit", 5),
      PM.ingredient("advanced-circuit", 5),
      PM.ingredient("pm-vulcanised-rubber", 10),
      PM.ingredient("pm-glass-pane", 10)
    },
    results = 
    {
      PM.product("pm-lithium-sulfur-battery-equipment"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lithium-sulfur-battery-mk2-equipment",
    subgroup = "pm-modular-storage",
    order = "d",
    enabled = false,
    energy_required = 12.5,
    ingredients = 
    {
      PM.ingredient("pm-lithium-sulfur-battery-equipment", 4),
      PM.ingredient("pm-speed-module-light", 1),
      PM.ingredient("low-density-structure", 2),
      PM.ingredient("processing-unit", 5)
    },
    results = 
    {
      PM.product("pm-lithium-sulfur-battery-mk2-equipment"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ruby-dust",
    energy_required = 5,
    categories = {"pm-crushing"},
    subgroup = "pm-ruby-ptm",
    order = "a",
    enabled = false,
    crafting_machine_tint = 
    {
        primary = {1, 0.082, 0.267, 0.8}
    },
    ingredients = 
    {
      PM.ingredient("pm-ruby", 5),
    },
    results = 
    {
      PM.product("pm-ruby-dust"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-citrine-dust",
    energy_required = 5,
    categories = {"pm-crushing"},
    subgroup = "pm-citrine-ptm",
    order = "a",
    enabled = false,
    crafting_machine_tint = 
    {
        primary = {1, 0.667, 0.082, 0.8}
    },
    ingredients = 
    {
      PM.ingredient("pm-citrine", 5),
    },
    results = 
    {
      PM.product("pm-citrine-dust"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-emerald-dust",
    energy_required = 5,
    categories = {"pm-crushing"},
    subgroup = "pm-emerald-ptm",
    order = "a",
    enabled = false,
    crafting_machine_tint = 
    {
        primary = {0.086, 0.8, 0.133, 0.8}
    },
    ingredients = 
    {
      PM.ingredient("pm-emerald", 5),
    },
    results = 
    {
      PM.product("pm-emerald-dust"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sapphire-dust",
    energy_required = 5,
    categories = {"pm-crushing"},
    subgroup = "pm-sapphire-ptm",
    order = "a",
    enabled = false,
    crafting_machine_tint = 
    {
        primary = {0.114, 0.902, 0.922, 0.8}
    },
    ingredients = 
    {
      PM.ingredient("pm-sapphire", 5),
    },
    results = 
    {
      PM.product("pm-sapphire-dust"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lapis-lazuli-dust",
    energy_required = 5,
    categories = {"pm-crushing"},
    subgroup = "pm-lapis-lazuli-ptm",
    order = "a",
    enabled = false,
    crafting_machine_tint = 
    {
        primary = {0.114, 0.392, 0.922, 0.8}
    },
    ingredients = 
    {
      PM.ingredient("pm-lapis-lazuli", 5),
    },
    results = 
    {
      PM.product("pm-lapis-lazuli-dust"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-garnet-dust",
    energy_required = 5,
    categories = {"pm-crushing"},
    subgroup = "pm-garnet-ptm",
    order = "a",
    enabled = false,
    crafting_machine_tint = 
    {
        primary = {0.863, 0.114, 0.922, 0.8}
    },
    ingredients = 
    {
      PM.ingredient("pm-garnet", 5),
    },
    results = 
    {
      PM.product("pm-garnet-dust"):amount(10):done()
    }
  },

  {
    type = "recipe",
    name = "pm-ruby-leeching",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/ruby-leeching.png",
    energy_required = 5,
    categories = {"chemistry"},
    subgroup = "pm-ruby-ptm",
    order = "b",
    enabled = false,
    ingredients = 
    {
      PM.ingredient("pm-ruby-dust", 5),
      PM.ingredient("pm-chromic-acid", 10, "fluid")
    },
    results = 
    {
      PM.product("pm-aluminium-ore"):amount(6, 14):done(),
      PM.product("pm-oxygen-gas", "fluid"):amount(10, 22):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-citrine-leeching",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/citrine-leeching.png",
    energy_required = 5,
    categories = {"chemistry"},
    subgroup = "pm-citrine-ptm",
    order = "b",
    enabled = false,
    ingredients = 
    {
      PM.ingredient("pm-citrine-dust", 5),
      PM.ingredient("pm-chromic-acid", 10, "fluid")
    },
    results = 
    {
      PM.product("pm-industrial-grade-silicon-ore"):amount(1, 5):chance(0.75):done(),
      PM.product("pm-oxygen-gas", "fluid"):amount(5, 11):done(),
      PM.product("iron-ore"):amount(0, 3):chance(0.65):done()
    }
  },
  {
    type = "recipe",
    name = "pm-emerald-leeching",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/emerald-leeching.png",
    energy_required = 5,
    categories = {"chemistry"},
    subgroup = "pm-emerald-ptm",
    order = "b",
    enabled = false,
    ingredients = 
    {
      PM.ingredient("pm-emerald-dust", 5),
      PM.ingredient("pm-chromic-acid", 10, "fluid")
    },
    results = 
    {
      PM.product("pm-chromium-ore"):amount(2, 8):chance(0.7):done(),
      PM.product("pm-beryl"):amount(0, 6):done(),
      PM.product("pm-oxygen-gas", "fluid"):amount(10, 22):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-sapphire-leeching",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/sapphire-leeching.png",
    energy_required = 5,
    categories = {"chemistry"},
    subgroup = "pm-sapphire-ptm",
    order = "b",
    enabled = false,
    ingredients = 
    {
      PM.ingredient("pm-sapphire-dust", 5),
      PM.ingredient("pm-chromic-acid", 10, "fluid")
    },
    results = 
    {
      PM.product("pm-aluminium-ore"):amount(5, 12):done(),
      PM.product("pm-oxygen-gas", "fluid"):amount(12, 18):done(),
      PM.product("pm-boron", "fluid"):amount(0, 2):chance(0.12):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lapis-lazuli-leeching",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/lapis-lazuli-leeching.png",
    energy_required = 5,
    categories = {"chemistry"},
    subgroup = "pm-lapis-lazuli-ptm",
    order = "b",
    enabled = false,
    ingredients = 
    {
      PM.ingredient("pm-lapis-lazuli-dust", 5),
      PM.ingredient("pm-chromic-acid", 10, "fluid")
    },
    results = 
    {
      PM.product("pm-sodium"):amount(4, 8):done(),
      PM.product("sulfur"):amount(2, 7):done(),
      PM.product("pm-calcite"):amount(0, 3):chance(0.6):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-garnet-leeching",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/garnet-leeching.png",
    energy_required = 5,
    categories = {"chemistry"},
    subgroup = "pm-garnet-ptm",
    order = "b",
    enabled = false,
    ingredients = 
    {
      PM.ingredient("pm-garnet-dust", 5),
      PM.ingredient("pm-chromic-acid", 10, "fluid")
    },
    results = 
    {
      PM.product("pm-manganese-ore"):amount(6, 14):done(),
      PM.product("pm-industrial-grade-silicon-ore"):amount(1, 5):chance(0.55):done(),
      PM.product("pm-calcium-ore"):amount(4, 8):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-ruby-voiding",
    crafting_machine_tint =
    {
        primary = {0.902, 0.718, 0.718}
    },
    categories = {"pm-mixing"},
    subgroup = "pm-ruby-ptm",
    order = "ba",
    enabled = false,
    energy_required = 10,
    main_product = "pm-ruby-dust",
    ingredients = 
    {
      PM.ingredient("pm-ruby-dust", 5),
      PM.ingredient("pm-acidic-water", 20, "fluid"),
      PM.ingredient("water", 60, "fluid")
    },
    results = 
    {
      PM.product("pm-ruby-dust"):amount(0, 4):ignored(4):done(),
      PM.product("water", "fluid"):amount(10, 45):done()
    }
  },
  {
    type = "recipe",
    name = "pm-citrine-voiding",
    crafting_machine_tint =
    {
        primary = {0.902, 0.812, 0.718}
    },
    categories = {"pm-mixing"},
    subgroup = "pm-citrine-ptm",
    order = "ba",
    enabled = false,
    energy_required = 10,
    main_product = "pm-citrine-dust",
    ingredients = 
    {
      PM.ingredient("pm-citrine-dust", 5),
      PM.ingredient("pm-acidic-water", 20, "fluid"),
      PM.ingredient("water", 60, "fluid")
    },
    results = 
    {
      PM.product("pm-citrine-dust"):amount(0, 4):ignored(4):done(),
      PM.product("water", "fluid"):amount(10, 45):done()
    }
  },
  {
    type = "recipe",
    name = "pm-emerald-voiding",
    crafting_machine_tint =
    {
        primary = {0.718, 0.902, 0.718}
    },
    categories = {"pm-mixing"},
    subgroup = "pm-emerald-ptm",
    order = "ba",
    enabled = false,
    energy_required = 10,
    main_product = "pm-emerald-dust",
    ingredients = 
    {
      PM.ingredient("pm-emerald-dust", 5),
      PM.ingredient("pm-acidic-water", 20, "fluid"),
      PM.ingredient("water", 60, "fluid")
    },
    results = 
    {
      PM.product("pm-emerald-dust"):amount(0, 4):ignored(4):done(),
      PM.product("water", "fluid"):amount(10, 45):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lapis-lazuli-voiding",
    crafting_machine_tint =
    {
        primary = {0.718, 0.808, 0.902}
    },
    categories = {"pm-mixing"},
    subgroup = "pm-lapis-lazuli-ptm",
    order = "ba",
    enabled = false,
    energy_required = 10,
    main_product = "pm-lapis-lazuli-dust",
    ingredients = 
    {
      PM.ingredient("pm-lapis-lazuli-dust", 5),
      PM.ingredient("pm-acidic-water", 20, "fluid"),
      PM.ingredient("water", 60, "fluid")
    },
    results = 
    {
      PM.product("pm-lapis-lazuli-dust"):amount(0, 4):ignored(4):done(),
      PM.product("water", "fluid"):amount(10, 45):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sapphire-voiding",
    crafting_machine_tint =
    {
        primary = {0.718, 0.902, 0.878}
    },
    categories = {"pm-mixing"},
    subgroup = "pm-sapphire-ptm",
    order = "ba",
    enabled = false,
    energy_required = 10,
    main_product = "pm-sapphire-dust",
    ingredients = 
    {
      PM.ingredient("pm-sapphire-dust", 5),
      PM.ingredient("pm-acidic-water", 20, "fluid"),
      PM.ingredient("water", 60, "fluid")
    },
    results = 
    {
      PM.product("pm-sapphire-dust"):amount(0, 4):ignored(4):done(),
      PM.product("water", "fluid"):amount(10, 45):done()
    }
  },
  {
    type = "recipe",
    name = "pm-garnet-voiding",
    crafting_machine_tint =
    {
        primary = {0.89, 0.718, 0.902}
    },
    categories = {"pm-mixing"},
    subgroup = "pm-garnet-ptm",
    order = "ba",
    enabled = false,
    energy_required = 10,
    main_product = "pm-garnet-dust",
    ingredients = 
    {
      PM.ingredient("pm-garnet-dust", 5),
      PM.ingredient("pm-acidic-water", 20, "fluid"),
      PM.ingredient("water", 60, "fluid")
    },
    results = 
    {
      PM.product("pm-garnet-dust"):amount(0, 4):ignored(4):done(),
      PM.product("water", "fluid"):amount(10, 45):done()
    }
  },
  {
    type = "recipe",
    name = "pm-garnet-saw",
    energy_required = 5,
    categories = {"advanced-crafting"},
    subgroup = "pm-garnet-ptm",
    order = "d",
    enabled = false,
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-garnet-dust", 5),
      PM.ingredient("pm-lightweight-panelling", 5),
      PM.ingredient("pm-stainless-steel-alloy", 3)
    },
    results = 
    {
      PM.product("pm-saw"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cut-ruby",
    energy_required = 10,
    main_product = "pm-cut-ruby",
    subgroup = "pm-ruby-ptm",
    order = "c",
    enabled = false,
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-saw", 1),
      PM.ingredient("pm-ruby", 8)
    },
    results = 
    {
      PM.product("pm-cut-ruby"):amount(0, 4):done(),
      PM.product("pm-ruby"):amount(2, 6):chance(0.9):catalyst(6):done(),
      PM.product("pm-saw"):amount(1):chance(0.98):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sapphire-cutting",
    energy_required = 10,
    main_product = "pm-cut-sapphire",
    subgroup = "pm-sapphire-ptm",
    order = "c",
    enabled = false,
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-saw", 1),
      PM.ingredient("pm-sapphire", 8)
    },
    results = 
    {
      PM.product("pm-cut-sapphire"):amount(0, 4):done(),
      PM.product("pm-sapphire"):amount(2, 6):chance(0.9):catalyst(6):done(),
      PM.product("pm-saw"):amount(1):chance(0.98):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ruby-laser-head",
    energy_required = 5,
    subgroup = "pm-ruby-ptm",
    order = "d",
    enabled = false,
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-cut-ruby", 2),
      PM.ingredient("pm-glass-pane", 8),
      PM.ingredient("pm-indium-wire", 8),
      PM.ingredient("processing-unit", 3),
      PM.ingredient("pm-heavyweight-panelling", 12)
    },
    results = 
    {
      PM.product("pm-ruby-laser-head"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sapphire-laser-head",
    energy_required = 5,
    subgroup = "pm-sapphire-ptm",
    order = "e",
    enabled = false,
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-titanium-sapphire", 1),
      PM.ingredient("pm-glass-pane", 6),
      PM.ingredient("pm-indium-wire", 6),
      PM.ingredient("processing-unit", 2),
      PM.ingredient("pm-heavyweight-panelling", 8)
    },
    results = 
    {
      PM.product("pm-sapphire-laser-head"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lapis-lazuli-dye",
    energy_required = 12,
    categories = {"pm-washing"},
    subgroup = "pm-lapis-lazuli-ptm",
    order = "c",
    enabled = false,
    main_product = "pm-cobalt-blue",
    ingredients = 
    {
      PM.ingredient("pm-lapis-lazuli-dust", 6),
      PM.ingredient("pm-oxygen-gas", 12, "fluid")
    },
    results = 
    {
      PM.product("pm-cobalt-blue"):amount(4, 10):done(),
      PM.product("pm-sulfur-dioxide", "fluid"):amount(4, 8):chance(0.25):done()
    }
  },
  {
    type = "recipe",
    name = "pm-garnet-seawater-desaltination",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/water-desaltination.png",
    subgroup = "pm-garnet-ptm",
    order = "c",
    categories = {"pm-evaporation"},
    hide_from_player_crafting = true,
    enabled = false,
    energy_required = 1.25,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-seawater", 150, "fluid"),
      PM.ingredient("pm-garnet-dust", 5)
    },
    results =
    {
      PM.product("water", "fluid"):amount(100, 120):done(),
      PM.product("pm-sea-salt"):amount(50, 95):done(),
      PM.product("pm-garnet-dust"):amount(1, 5):catalyst(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ruby-crystal-slurry",
    crafting_machine_tint =
    {
        primary = {0.902, 0.518, 0.518}
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-mixing"},
    subgroup = "pm-ruby-ptm",
    order = "x",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-ruby-dust", 5),
      PM.ingredient("sulfuric-acid", 8, "fluid"),
      PM.ingredient("pm-sodium-sulfite", 2)
    },
    results = 
    {
      PM.product("pm-crystal-slurry", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-citrine-crystal-slurry",
    crafting_machine_tint =
    {
        primary = {0.902, 0.812, 0.518}
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-mixing"},
    subgroup = "pm-citrine-ptm",
    order = "x",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-citrine-dust", 5),
      PM.ingredient("sulfuric-acid", 8, "fluid"),
      PM.ingredient("pm-sodium-sulfite", 2)
    },
    results = 
    {
      PM.product("pm-crystal-slurry", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-emerald-crystal-slurry",
    crafting_machine_tint =
    {
        primary = {0.518, 0.902, 0.518}
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-mixing"},
    subgroup = "pm-emerald-ptm",
    order = "x",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-emerald-dust", 5),
      PM.ingredient("sulfuric-acid", 8, "fluid"),
      PM.ingredient("pm-sodium-sulfite", 2)
    },
    results = 
    {
      PM.product("pm-crystal-slurry", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sapphire-crystal-slurry",
    crafting_machine_tint =
    {
        primary = {0.518, 0.902, 0.878}
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-mixing"},
    subgroup = "pm-sapphire-ptm",
    order = "x",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-sapphire-dust", 5),
      PM.ingredient("sulfuric-acid", 8, "fluid"),
      PM.ingredient("pm-sodium-sulfite", 2)
    },
    results = 
    {
      PM.product("pm-crystal-slurry", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lapis-lazuli-crystal-slurry",
    crafting_machine_tint =
    {
        primary = {0.518, 0.608, 0.902}
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-mixing"},
    subgroup = "pm-lapis-lazuli-ptm",
    order = "x",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-lapis-lazuli-dust", 5),
      PM.ingredient("sulfuric-acid", 8, "fluid"),
      PM.ingredient("pm-sodium-sulfite", 2)
    },
    results = 
    {
      PM.product("pm-crystal-slurry", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-garnet-crystal-slurry",
    crafting_machine_tint =
    {
        primary = {0.89, 0.518, 0.902}
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-mixing"},
    subgroup = "pm-garnet-ptm",
    order = "x",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-garnet-dust", 5),
      PM.ingredient("sulfuric-acid", 8, "fluid"),
      PM.ingredient("pm-sodium-sulfite", 2)
    },
    results = 
    {
      PM.product("pm-crystal-slurry", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-gunpowder",
    enabled = false,
    energy_required = 3,
    categories = {"chemistry", "pm-acids"},
    subgroup = "ammo",
    order = "A",
    allow_productivity = true,
    main_product = "pm-gunpowder",
    ingredients = 
    {
      PM.ingredient("pm-carbon", 12),
      PM.ingredient("sulfur", 4),
      PM.ingredient("pm-seawater", 40, "fluid")
    },
    results = 
    {
      PM.product("pm-gunpowder"):amount(2):done(),
      PM.product("pm-acidic-water", "fluid"):amount(10, 15):chance(0.8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-water-hydrogen-peroxide",
    enabled = false,
    energy_required = 10,
    categories = {"pm-electrolysis"},
    subgroup = "pm-rockets",
    order = "a",
    allow_productivity = true,
    main_product = "pm-hydrogen-peroxide",
    ingredients = 
    {
      PM.ingredient("pm-oxygen-gas", 50, "fluid"),
      PM.ingredient("pm-hydrogen-gas", 50, "fluid")
    },
    results = 
    {
      PM.product("pm-hydrogen-peroxide", "fluid"):amount(12, 25):chance(0.5):done(),
      PM.product("water", "fluid"):amount(12, 25):chance(0.5):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-silicon-wafer",
    enabled = false,
    energy_required = 2.5,
    subgroup = "pm-silicon-mt",
    order = "k",
    allow_productivity = true,
    main_product = "pm-silicon-wafer",
    ingredients = 
    {
      PM.ingredient("pm-polysilicon-rod", 1),
      PM.ingredient("pm-saw", 1)
    },
    results = 
    {
      PM.product("pm-silicon-wafer"):amount(10):done(),
      PM.product("pm-saw"):amount(1):chance(0.98):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-barely-etched-silicon-wafer",
    enabled = false,
    energy_required = 7.5,
    categories = {"pm-advanced-crafting-with-fluid"},
    subgroup = "pm-silicon-mt",
    order = "l",
    ingredients = 
    {
      PM.ingredient("pm-silicon-wafer", 1),
      PM.ingredient("pm-ferric-chloride", 10, "fluid")
    },
    results = 
    {
      PM.product("pm-barely-etched-silicon-wafer"):amount(1):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-etched-silicon-wafer",
    enabled = false,
    energy_required = 7.5,
    categories = {"pm-advanced-crafting-with-fluid"},
    subgroup = "pm-silicon-mt",
    order = "la",
    ingredients = 
    {
      PM.ingredient("pm-barely-etched-silicon-wafer", 1),
      PM.ingredient("pm-phosphoric-acid", 10, "fluid"),
    },
    results = 
    {
      PM.product("pm-etched-silicon-wafer"):amount(1):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-electronic-circuit-breadboard",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/circuit-breadboard.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ores/germanium-ore-icon.png",
        icon_size = 64,
        scale = 0.4
      },
    },
    crafting_machine_tint =
    {
        primary = tints.electronic_breadboard, --north breadboard
        secondary = tints.electronic_breadboard, --south breadboard
        tertiary = tints.empty, --left pipe/container
        quaternary = tints.empty --right pipe/container
    },
    enabled = false,
    energy_required = 1,
    categories = {"crafting", "pm-circuit-boards"},
    subgroup = "pm-advanced-circuits",
    order = "a",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-germanium-ore", 2),
      PM.ingredient("pm-glass-fibers", 3),
      PM.ingredient("pm-nickel-plate", 4)
    },
    results = 
    {
      PM.product("pm-electronic-breadboard"):amount(6):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-electronic-integrated-circuits",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/advanced-basic-integrated-circuits.png",
    enabled = false,
    subgroup = "pm-advanced-circuits",
    order = "b",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-etched-silicon-wafer", 1),
      PM.ingredient("pm-tin-plate", 4),
      PM.ingredient("pm-gold-wire", 2)
    },
    results = 
    {
      PM.product("pm-electronic-integrated-circuits"):amount(9):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-fluid-circuit-breadboard",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluid-circuit-breadboard.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ores/germanium-ore-icon.png",
        icon_size = 64,
        scale = 0.4
      },
    },
    crafting_machine_tint =
    {
        primary = tints.fluid_resistant_breadboard, --north breadboard
        secondary = tints.fluid_resistant_breadboard, --south breadboard
        tertiary = tints.empty, --left pipe/container
        quaternary = tints.empty --right pipe/container
    },
    energy_required = 1.5,
    categories = {"crafting", "pm-circuit-boards"},
    subgroup = "pm-advanced-circuits",
    order = "c",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-electronic-breadboard", 3),
      PM.ingredient("pm-germanium-ore", 2),
      PM.ingredient("pm-glass-fibers", 3),
      PM.ingredient("pm-vulcanised-rubber", 4)
    },
    results =
    {
      PM.product("pm-fluid-breadboard"):amount(6):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-fluid-integrated-circuits",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/advanced-fluid-integrated-circuits.png",
    energy_required = 1,
    subgroup = "pm-advanced-circuits",
    order = "d",
    enabled = false, 
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-etched-silicon-wafer", 1),
      PM.ingredient("pm-gold-wire", 3),
      PM.ingredient("pm-titanium-plate", 2),
      PM.ingredient("pm-tin-plate", 2),
    },
    results =
    {
      PM.product("pm-fluid-integrated-circuits"):amount(9):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-advanced-circuit-breadboard",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/advanced-circuit-breadboard.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ores/germanium-ore-icon.png",
        icon_size = 64,
        scale = 0.4
      },
    },
    crafting_machine_tint =
    {
        primary = tints.advanced_breadboard, --north breadboard
        secondary = tints.advanced_breadboard, --south breadboard
        tertiary = tints.empty, --left pipe/container
        quaternary = tints.empty --right pipe/container
    },
    energy_required = 3,
    categories = {"crafting", "pm-circuit-boards"},
    subgroup = "pm-advanced-circuits",
    order = "e",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-germanium-ore", 3),
      PM.ingredient("pm-palladium-plate", 6),
      PM.ingredient("pm-glass-fibers", 4),
      PM.ingredient("pm-fluid-breadboard", 3),
    },
    results = 
    {
      PM.product("pm-advanced-circuit-breadboard"):amount(6):done()
    },
  },
  {
    type = "recipe",
    name = "pm-advanced-advanced-integrated-circuits",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/advanced-advanced-integrated-circuits.png",
    energy_required = 1,
    subgroup = "pm-advanced-circuits",
    order = "f",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-polytetrafluoroethylene", 2),
      PM.ingredient("pm-tin-plate", 2),
      PM.ingredient("pm-etched-silicon-wafer", 2),
      PM.ingredient("pm-indium-wire", 3),
    },
    results = 
    {
      PM.product("pm-advanced-integrated-circuits"):amount(9):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-processing-circuit-breadboard",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/processing-breadboard.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ores/germanium-ore-icon.png",
        icon_size = 64,
        scale = 0.4
      },
    },
    crafting_machine_tint =
    {
        primary = tints.processing_breadboard, --north breadboard
        secondary = tints.processing_breadboard, --south breadboard
        tertiary = tints.boron, --left pipe/container
        quaternary = tints.ferric_chloride --right pipe/container
    },
    energy_required = 4.5,
    categories = {"pm-advanced-crafting-with-fluid", "pm-circuit-boards"},
    subgroup = "pm-advanced-circuits",
    order = "g",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-germanium-ore", 3),
      PM.ingredient("pm-ferric-chloride", 5, "fluid"),
      PM.ingredient("pm-boron", 5, "fluid"),
      PM.ingredient("pm-glass-fibers", 6),
      PM.ingredient("pm-advanced-circuit-breadboard", 3),
      PM.ingredient("pm-cobalt-blue", 4)
    },
    results = 
    {
      PM.product("pm-processing-breadboard"):amount(6):done()
    },
  },
  {
    type = "recipe",
    name = "pm-better-processing-integrated-circuits",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/advanced-processing-integrated-circuits.png",
    energy_required = 1,
    subgroup = "pm-advanced-circuits",
    order = "h",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-etched-silicon-wafer", 2),
      PM.ingredient("pm-tin-plate", 4),
      PM.ingredient("pm-gallium-arsenide", 2),
      PM.ingredient("pm-indium-wire", 3),
    },
    results =
    {
      PM.product("pm-processing-integrated-circuits"):amount(9):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-semiconductor",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/recipes/advanced-semiconfuctor.png",
    enabled = false,
    energy_required = 3,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-advanced-circuits",
    order = "i",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-advanced-integrated-circuits", 3),
      PM.ingredient("pm-etched-silicon-wafer", 2),
      PM.ingredient("pm-germanium-ore", 3),
      PM.ingredient("pm-thallium-plate", 5),
      PM.ingredient("pm-phosphoric-acid", 6, "fluid")
    },
    results =
    {
      PM.product("pm-semiconductor"):amount(6):done()
    }
  },
  {
    type = "recipe",
    name = "pm-dimethyldichlorosilane",
    enabled = false,
    energy_required = 6,
    categories = {"chemistry"},
    subgroup = "pm-silicon-mt",
    order = "db",
    main_product = "pm-dimethyldichlorosilane",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-dichlorosilane", 8, "fluid"),
      PM.ingredient("copper-plate", 4),
      PM.ingredient("pm-industrial-grade-silicon-ore", 2),
      PM.ingredient("pm-methyl-chloride", 5, "fluid")
    },
    results = 
    {
      PM.product("pm-dimethyldichlorosilane", "fluid"):amount(4):done(),
      PM.product("pm-hydrochloric-acid", "fluid"):amount(2, 4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-liquid-silicone",
    enabled = false,
    energy_required = 3,
    categories = {"pm-washing"},
    allow_productivity = true,
    crafting_machine_tint = 
    {
        primary = {r = 0.8, g = 0.7, b = 0.7}
    },
    ingredients = 
    {
      PM.ingredient("pm-dimethyldichlorosilane", 4, "fluid"),
      PM.ingredient("water", 10, "fluid")
    },
    results = 
    {
      PM.product("pm-liquid-silicone", "fluid"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-tri-to-dichlorosilane",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/tri-to-dichlorosilane.png",
    energy_required = 2,
    enabled = false,
    categories = {"chemistry"},
    main_product = "pm-dichlorosilane",
    ingredients = 
    {
      PM.ingredient("pm-trichlorosilane", 8, "fluid"),
      PM.ingredient("pm-hydrogen-gas", 16, "fluid")
    },
    results =
    {
      PM.product("pm-dichlorosilane", "fluid"):amount(2, 8):done(),
      PM.product("pm-hydrochloric-acid", "fluid"):amount(4, 10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-di-to-trichlorosilane",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/di-to-trichlorosilane.png",
    energy_required = 2,
    enabled = false,
    categories = {"pm-moltening"},
    main_product = "pm-trichlorosilane",
    ingredients = 
    {
      PM.ingredient("pm-dichlorosilane", 8, "fluid"),
      PM.ingredient("pm-ammonium-chloride", 4)
    },
    results =
    {
      PM.product("pm-trichlorosilane", "fluid"):amount(2, 8):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-concrete-slurry",
    crafting_machine_tint = 
    {
        primary = {0.686, 0.71, 0.729}
    },
    enabled = false,
    energy_required = 10,
    categories = {"pm-mixing"},
    subgroup = "terrain",
    order = "A",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-calcium-dust", 8),
      PM.ingredient("pm-bitumen", 6),
      PM.ingredient("water", 75, "fluid"),
      PM.ingredient("stone-brick", 10)
    },
    results = 
    {
      PM.product("pm-concrete-slurry", "fluid"):amount(50):done()
    }
  },
  {
    type = "recipe",
    name = "pm-polydimethylsiloxane",
    energy_required = 8,
    enabled = false,
    categories = {"chemistry"},
    subgroup = "pm-coolant",
    order = "d",
    allow_productivity = true,
    main_product = "pm-polydimethylsiloxane",
    ingredients = 
    {
      PM.ingredient("pm-liquid-silicone", 4, "fluid"),
      PM.ingredient("water", 40, "fluid"),
      PM.ingredient("pm-cobalt-catalyst", 3)
    },
    results = 
    {
      PM.product("pm-polydimethylsiloxane", "fluid"):amount(8):done(),
      PM.product("pm-cobalt-catalyst"):amount(3):chance(0.2, 1):catalyst(3):done(),
      PM.product("pm-catalyst-container"):amount(3):chance(0, 0.2):catalyst(3):done(),
      PM.product("pm-hydrochloric-acid", "fluid"):amount(8, 12):done()
    }
  },
  {
    type = "recipe",
    name = "pm-aluminium-low-density-structure",
    icons = 
    {
      {
        icon = "__base__/graphics/icons/low-density-structure.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/aluminium-plate.png",
        scale = 0.38,
      },
    },
    energy_required = 15,
    enabled = false,
    subgroup = "pm-density-structures", 
    order = "c",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-aluminium-plate", 15),
      PM.ingredient("pm-lightweight-framing", 10),
      PM.ingredient("pm-antimony-ore", 8),
      PM.ingredient("pm-polytetrafluoroethylene", 3)
    },
    results = 
    {
      PM.product("low-density-structure"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-tin-low-density-structure",
    icons = 
    {
      {
        icon = "__base__/graphics/icons/low-density-structure.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/tin-plate.png",
        scale = 0.38,
      },
    },
    energy_required = 15,
    enabled = false,
    subgroup = "pm-density-structures", 
    order = "d",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-tin-plate", 8),
      PM.ingredient("pm-lightweight-framing", 25),
      PM.ingredient("pm-antimony-ore", 3),
      PM.ingredient("pm-polytetrafluoroethylene", 5)
    },
    results = 
    {
      PM.product("low-density-structure"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-copper-heating-coil",
    energy_required = 7.5,
    enabled = false,
    subgroup = "pm-coils",
    order = "a",
    ingredients =
    {
      PM.ingredient("pm-lightweight-framing", 5),
      PM.ingredient("copper-plate", 10),
    },
    results = 
    {
      PM.product("pm-copper-heating-coil"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-aluminium-heating-coil",
    energy_required = 7.5,
    enabled = false,
    subgroup = "pm-coils",
    order = "b",
    ingredients = 
    {
      PM.ingredient("pm-lightweight-framing", 5),
      PM.ingredient("pm-aluminium-plate", 10),
    },
    results = 
    {
      PM.product("pm-aluminium-heating-coil"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-tungsten-heating-coil",
    energy_required = 7.5,
    enabled = false,
    subgroup = "pm-coils",
    order = "c",
    ingredients = 
    {
      PM.ingredient("pm-lightweight-framing", 5),
      PM.ingredient("pm-tungsten-plate", 10),
    },
    results = 
    {
      PM.product("pm-tungsten-heating-coil"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molybdenum-heating-coil",
    energy_required = 7.5,
    enabled = false,
    subgroup = "pm-coils",
    order = "d",
    ingredients = 
    {
      PM.ingredient("pm-lightweight-framing", 5),
      PM.ingredient("pm-molybdenum-ore", 10),
    },
    results =
    {
      PM.product("pm-molybdenum-heating-coil"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-gold-heating-coil",
    energy_required = 7.5,
    enabled = false,
    subgroup = "pm-coils",
    order = "e",
    ingredients = 
    {
      PM.ingredient("pm-lightweight-framing", 5),
      PM.ingredient("pm-gold-plate", 10),
    },
    results = 
    {
      PM.product("pm-gold-heating-coil"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-kasethal-heating-coil",
    energy_required = 7.5,
    enabled = false,
    subgroup = "pm-coils",
    order = "f",
    ingredients = 
    {
      PM.ingredient("pm-lightweight-framing", 5),
      PM.ingredient("pm-kasethal-plate", 10),
    },
    results = 
    {
      PM.product("pm-kasethal-heating-coil"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-inconel-625-heating-coil",
    energy_required = 7.5,
    enabled = false,
    subgroup = "pm-coils",
    order = "f",
    ingredients = 
    {
      PM.ingredient("pm-lightweight-framing", 5),
      PM.ingredient("pm-inconel-625-plate", 10),
    },
    results = 
    {
      PM.product("pm-inconel-625-heating-coil"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-calcium-sulfate-concrete",
    energy_required = 2.5,
    enabled = false,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
      PM.ingredient("pm-concrete-slurry", 10, "fluid"),
      PM.ingredient("pm-heavyweight-framing", 8),
      PM.ingredient("pm-calcium-sulfate", 4),
      PM.ingredient("pm-sand", 6)
    },
    results = 
    {
      PM.product("concrete"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-calcium-sulfate-refined-concrete",
    energy_required = 5,
    enabled = false,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
      PM.ingredient("pm-concrete-slurry", 20, "fluid"),
      PM.ingredient("pm-heavyweight-framing", 8),
      PM.ingredient("pm-stainless-steel-alloy", 4),
      PM.ingredient("pm-calcium-sulfate", 4),
      PM.ingredient("pm-sand", 10)
    },
    results = 
    {
      PM.product("refined-concrete"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-spiderling-issy",
    categories = {"crafting-with-fluid"},
    energy_required = 45,
    enabled = false,
    ingredients =
    {
      PM.ingredient("advanced-circuit", 35),
      PM.ingredient("pm-solid-lubricant", 60),
      PM.ingredient("pm-vulcanised-rubber", 24),
      PM.ingredient("pm-lightweight-framing", 30),
      PM.ingredient("pm-polyethylene-plastic", 24),
      PM.ingredient("pm-RTG", 1)
    },
    results =
    {
      PM.product("pm-spiderling-issy"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-module-speed-light",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/speed-module-light.png",
        icon_size = 64
      },
    },
    energy_required = 5,
    subgroup = "pm-borosilicate-glassing",
    order = "i",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-borosilicate-glass", 6),
      PM.ingredient("pm-indium-wire", 12),
      PM.ingredient("pm-gallium-nitride", 3),
    },
    results =
    {
      PM.product("pm-speed-module-light"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-module-efficiency-light",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/efficiency-module-light.png",
        icon_size = 64
      },
    },
    energy_required = 5,
    enabled = false,
    subgroup = "pm-borosilicate-glassing",
    order = "j",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-borosilicate-glass", 6),
      PM.ingredient("pm-indium-wire", 12),
      PM.ingredient("pm-gallium-arsenide", 3),
    },
    results =
    {
      PM.product("pm-efficiency-module-light"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-module-productivity-light",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/productivity-module-light.png",
        icon_size = 64
      },
    },
    energy_required = 5,
    enabled = false,
    subgroup = "pm-borosilicate-glassing",
    order = "k",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-borosilicate-glass", 6),
      PM.ingredient("pm-indium-wire", 12),
      PM.ingredient("pm-aluminium-gallium-indium-phosphide", 3),
    },
    results =
    {
      PM.product("pm-productivity-module-light"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-empty-glass-ampule",
    categories = {"crafting-with-fluid"},
    energy_required = 10,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 6),
      PM.ingredient("pm-argon-gas", 5, "fluid")
    },
    results =
    {
      PM.product("pm-empty-glass-ampule"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-empty-glass-ampule",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/empty-glass-ampule.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
    },
    energy_required = 10,
    enabled = false,
    allow_productivity = true,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-borosilicate-glassing",
    order = "d",
    ingredients =
    {
      PM.ingredient("pm-borosilicate-glass", 6),
      PM.ingredient("pm-argon-gas", 8, "fluid")
    },
    results =
    {
      PM.product("pm-empty-glass-ampule"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-travelling-wave-amplifier-tube",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/TWAT.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
    },
    energy_required = 10,
    subgroup = "pm-borosilicate-glassing",
    order = "g",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-vacuum-tube", 1),
      PM.ingredient("pm-borosilicate-glass", 4),
      PM.ingredient("copper-cable", 8)
    },
    results =
    {
      PM.product("pm-travelling-wave-amplifier-tube"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-empty-reactor-cell",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/empty-fuel-cell.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
    },
    enabled = false,
    energy_required = 20,
    allow_productivity = true,
    subgroup = "pm-borosilicate-glassing",
    order = "h",
    ingredients =
    {
      PM.ingredient("pm-borosilicate-glass", 12),
      PM.ingredient("pm-lead-plate", 10),
      PM.ingredient("pm-zirconia", 12)
    },
    results =
    {
      PM.product("pm-empty-reactor-cell"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-vacuum-tube",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/vacuum-tube.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
    },
    enabled = false,
    subgroup = "pm-borosilicate-glassing",
    order = "f",
    energy_required = 7,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-platinum-plate", 3),
      PM.ingredient("pm-nickel-plate", 3),
      PM.ingredient("pm-borosilicate-glass", 6),
      PM.ingredient("pm-vacuum-tube-getter", 1)
    },
    results =
    {
      PM.product("pm-vacuum-tube"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-incendiary-rocket",
    enabled = false,
    energy_required = 8,
    ingredients =
    {
      PM.ingredient("explosive-rocket", 1),
      PM.ingredient("pm-magnesium-ore", 2),
      PM.ingredient("pm-gunpowder", 4)
    },
    results =
    {
      PM.product("pm-incendiary-rocket"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-nitric-oxide",
    enabled = false,
    energy_required = 3,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-nitric-oxide",
    ingredients =
    {
      PM.ingredient("pm-ammonia-gas", 5, "fluid"),
      PM.ingredient("pm-platinum-plate", 2),
      PM.ingredient("pm-oxygen-gas", 12, "fluid")
    },
    results =
    {
      PM.product("pm-platinum-plate"):amount(2):chance(0.85):catalyst(2):done(),
      PM.product("pm-nitric-oxide", "fluid"):amount(5):done(),
      PM.product("water", "fluid"):amount(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-nitric-acid",
    enabled = false,
    energy_required = 6,
    categories = {"pm-acids"},
    allow_productivity = true,
    main_product = "pm-nitric-acid",
    ingredients =
    {
      PM.ingredient("pm-nitric-oxide", 7.5, "fluid"),
      PM.ingredient("water", 15, "fluid"),
    },
    results =
    {
      PM.product("pm-nitric-acid", "fluid"):amount(5):done(),
      PM.product("pm-hydrogen-gas", "fluid"):amount(6, 15):done()
    }
  },
  {
    type = "recipe",
    name = "pm-aqua-regia",
    enabled = false,
    energy_required = 6,
    categories = {"oil-processing"},
    allow_productivity = true,
    main_product = "pm-aqua-regia",
    ingredients =
    {
      PM.ingredient("pm-nitric-acid", 10, "fluid"),
      PM.ingredient("pm-hydrochloric-acid", 30, "fluid")
    },
    results =
    {
      PM.product("pm-aqua-regia", "fluid"):amount(10):done(),
      PM.product("water", "fluid"):amount(7.5):done(),
      PM.product("pm-nitrosyl-chloride", "fluid"):amount(3, 5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-nitrosyl-seperation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/nitrosyl-seperation.png",
    enabled = false,
    energy_required = 3,
    categories = {"chemistry"},
    subgroup = "pm-nitric-acid-rnm",
    order = "e",
    ingredients = 
    {
        PM.ingredient("pm-nitrosyl-chloride", 10, "fluid"),
    },
    results = 
    {
        PM.product("pm-nitric-oxide", "fluid"):amount(0, 5):done(),
        PM.product("pm-chlorine", "fluid"):amount(0, 5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-tantalum-advanced-electric-engine-unit",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/advanced-electric-engine-unit.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/tantalum-contacts.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.23
      },
    },
    enabled = false,
    energy_required = 10,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("electric-engine-unit", 1),
      PM.ingredient("pm-light-lubricant", 5, "fluid"),
      PM.ingredient("pm-fluid-circuit", 6),
      PM.ingredient("processing-unit", 5),
      PM.ingredient("pm-kasethal-plate", 3),
      PM.ingredient("pm-tantalum-contacts", 8)
    },
    results =
    {
      PM.product("pm-advanced-electric-engine-unit"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-niobium-advanced-electric-engine-unit",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/advanced-electric-engine-unit.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/niobium-contacts.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.23
      },
    },
    enabled = false,
    energy_required = 10,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("electric-engine-unit", 1),
      PM.ingredient("pm-light-lubricant", 5, "fluid"),
      PM.ingredient("pm-fluid-circuit", 6),
      PM.ingredient("processing-unit", 3),
      PM.ingredient("pm-kasethal-plate", 5),
      PM.ingredient("pm-niobium-contacts", 8)
    },
    results =
    {
      PM.product("pm-advanced-electric-engine-unit"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-light-lube-electric-engine-unit",
    icon_size = 64,
    icons = 
    {
      {
        icon = "__base__/graphics/icons/electric-engine-unit.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/light-lubricant.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    energy_required = 5,
    enabled = false,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-lubricant",
    order = "h",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-light-lubricant", 5, "fluid"),
      PM.ingredient("pm-gold-wire", 5),
      PM.ingredient("engine-unit", 1),
      PM.ingredient("advanced-circuit", 2),
      PM.ingredient("pm-kasethal-plate", 3)
    },
    results =
    {
      PM.product("electric-engine-unit"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-selenium-sulfur-battery-equipment",
    subgroup = "pm-modular-storage",
    order = "e",
    enabled = false,
    energy_required = 15,
    ingredients =
    {
      PM.ingredient("pm-selenium-sulfur-battery", 4),
      PM.ingredient("pm-borosilicate-glass", 8),
      PM.ingredient("low-density-structure", 3),
      PM.ingredient("processing-unit", 4),
      PM.ingredient("pm-fluid-circuit", 4)
    },
    results =
    {
      PM.product("pm-selenium-sulfur-battery-equipment"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-RTG-equipment",
    enabled = false,
    energy_required = 15,
    ingredients =
    {
      PM.ingredient("pm-RTG", 1),
      PM.ingredient("pm-strontium-fuel-rod", 5),
      PM.ingredient("pm-polyethylene-plastic", 8),
      PM.ingredient("pm-radiation-resistant-panelling", 12)
    },
    results =
    {
      PM.product("pm-RTG-equipment"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-rhenium-platinum-catalyst",
    energy_required = 3,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-rhenium-plate", 2),
      PM.ingredient("pm-platinum-plate", 3),
      PM.ingredient("pm-catalyst-container", 1)
    },
    results = {
      PM.product("pm-rhenium-platinum-catalyst"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-wood-strip-coke",
    icon_size = 64,
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/coke.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/wood-strips.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 2.4,
    categories = {"pm-coking"},
    subgroup = "pm-coke",
    order = "b",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("coal", 6),
      PM.ingredient("pm-wood-strips", 5)
    },
    results =
    {
      PM.product("pm-coke"):amount(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-coke",
    icon_size = 64,
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/coke.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/coal-tar.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 2.4,
    categories = {"pm-coking"},
    subgroup = "pm-coke",
    order = "c",
    emissions_multiplier = 0.75,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("coal", 9) --1.5:1 ratio with coal tar
    },
    results =
    {
      PM.product("pm-coke"):amount(4):done(),
      PM.product("pm-coal-tar"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-coal-tar-seperation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/coal-tar-seperation.png",
    enabled = false,
    energy_required = 3,
    categories = {"pm-washing"},
    subgroup = "pm-coke",
    order = "d",
    ingredients =
    {
      PM.ingredient("pm-coal-tar", 2),
      PM.ingredient("pm-acidic-water", 10, "fluid")
    },
    results =
    {
      PM.product("pm-coke"):amount(2):done(),
      PM.product("sulfur"):amount(1):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-advanced-coke",
    icon_size = 64,
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/coke.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/coal-gas.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 2.4,
    categories = {"pm-coking-with-fluid"},
    subgroup = "pm-coke",
    order = "e",
    emissions_multiplier = 0.66,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("coal", 10) --1.2:1 ratio with coal tar + gas
    },
    results =
    {
      PM.product("pm-coke"):amount(4):done(),
      PM.product("pm-coal-tar"):amount(2):done(),
      PM.product("pm-coal-gas", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-coal-gas-seperation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/coal-gas-seperation.png",
    enabled = false,
    energy_required = 3,
    categories = {"chemistry"},
    subgroup = "pm-coke",
    order = "f",
    main_product = "pm-coke",
    ingredients =
    {
      PM.ingredient("pm-coal-gas", 2.5, "fluid"),
      PM.ingredient("pm-vanadium-oxide-catalyst", 1)
    },
    results =
    {
      PM.product("pm-coke"):amount(1):done(),
      PM.product("pm-vanadium-oxide-catalyst"):amount(1):chance(0.1, 1):done(),
      PM.product("pm-catalyst-container"):amount(1):chance(0, 0.1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-tantalum-contacts",
    categories = {"crafting-with-fluid"},
    enabled = false,
    energy_required = 1,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-tantalum-plate", 2),
      PM.ingredient("pm-molten-osmiridium", 1, "fluid")
    },
    results =
    {
      PM.product("pm-tantalum-contacts"):amount(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-niobium-contacts",
    categories = {"crafting-with-fluid"},
    enabled = false,
    energy_required = 1,
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-niobium-plate", 2),
      PM.ingredient("pm-molten-osmiridium", 1, "fluid")
    },
    results =
    {
      PM.product("pm-niobium-contacts"):amount(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-speed-module-light",
    enabled = false,
    energy_required = 60,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-speed-module-light", 1),
      PM.ingredient("pm-1-3-5-oxadiazine-NON-host", 3),
      PM.ingredient("pm-radium-ore", 3),
      PM.ingredient("pm-borosilicate-glass", 3),
    },
    results = 
    {
      PM.product("pm-advanced-speed-module-light"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-efficiency-module-light",
    enabled = false,
    energy_required = 60,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-efficiency-module-light", 1),
      PM.ingredient("pm-tris-2-phenylpyridine-iridium", 3),
      PM.ingredient("pm-radium-ore", 3),
      PM.ingredient("pm-borosilicate-glass", 3),
    },
    results = 
    {
      PM.product("pm-advanced-efficiency-module-light"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-productivity-module-light",
    enabled = false,
    energy_required = 60,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-productivity-module-light", 1),
      PM.ingredient("pm-ir-piq-3", 3),
      PM.ingredient("pm-radium-ore", 3),
      PM.ingredient("pm-borosilicate-glass", 3),
    },
    results = 
    {
      PM.product("pm-advanced-productivity-module-light"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cyclohexane-carboxaldehyde-solution",
    enabled = false,
    energy_required = 2,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-cyclohexane-carboxaldehyde-solution",
    ingredients =
    {
      PM.ingredient("pm-benzene", 20, "fluid"),
      PM.ingredient("pm-carbon-monoxide", 40, "fluid"),
      PM.catalyst_ingredient("pm-rhodium-plate", 2, 2)
    },
    results =
    {
      PM.product("pm-cyclohexane-carboxaldehyde-solution", "fluid"):amount(10):done(),
      PM.product("pm-rhodium-plate"):amount(2):chance(0.85):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cyclohexane-carboxaldehyde",
    enabled = false,
    energy_required = 4,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-cyclohexane-carboxaldehyde",
    ingredients =
    {
      PM.ingredient("pm-cyclohexane-carboxaldehyde-solution", 10, "fluid"),
      PM.ingredient("pm-sodium-sulfite", 5)
    },
    results =
    {
      PM.product("pm-syngas", "fluid"):amount(5, 12.5):done(),
      PM.product("pm-cyclohexane-carboxaldehyde", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-phenylhydrazine-solution",
    crafting_machine_tint = 
    {
        primary = {0.882, 0.929, 0.941}
    },
    enabled = false,
    energy_required = 2,
    categories = {"pm-mixing"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-sodium-sulfite", 3),
      PM.ingredient("pm-sodium-hydroxide", 15, "fluid"),
      PM.ingredient("pm-sulfur-dioxide", 20, "fluid"),
      PM.ingredient("water", 40, "fluid")
    },
    results =
    {
      PM.product("pm-phenylhydrazine-solution", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-phenylhydrazine",
    enabled = false,
    energy_required = 4,
    categories = {"pm-crystallisation"},
    allow_productivity = true,
    main_product = "pm-phenylhydrazine",
    ingredients =
    {
      PM.ingredient("pm-phenylhydrazine-solution", 10, "fluid", 2),
      PM.ingredient("pm-cobalt-catalyst", 2),
      PM.ingredient("pm-palladium-catalyst", 2),
      PM.ingredient("pm-coolant", 10, "fluid", 1)
    },
    results =
    {
      PM.product("pm-hot-coolant", "fluid"):amount(10):catalyst(10):index(1):done(),
      PM.product("pm-phenylhydrazine"):amount(5):done(),
      PM.product("pm-palladium-catalyst"):amount(2):catalyst(2):done(),
      PM.product("pm-cobalt-catalyst"):amount(2):chance(0.2, 1):catalyst(2):done(),
      PM.product("pm-catalyst-container"):amount(2):chance(0, 0.2):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-acetic-acid",
    enabled = false,
    energy_required = 5,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-acetic-acid",
    ingredients =
    {
      PM.ingredient("pm-methanol", 7.5, "fluid"),
      PM.ingredient("pm-carbon-monoxide", 15, "fluid"),
      PM.ingredient("pm-rhodium-plate", 2)
    },
    results =
    {
      PM.product("pm-acetic-acid", "fluid"):amount(7.5):done(),
      PM.product("pm-rhodium-plate"):amount(2):chance(0.85):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-1-3-5-oxadiazine-NON-host",
    enabled = false,
    energy_required = 30,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    main_product = "pm-1-3-5-oxadiazine-NON-host",
    ingredients =
    {
      PM.ingredient("pm-cyclohexane-carboxaldehyde", 5, "fluid"),
      PM.ingredient("pm-phenylhydrazine", 5),
      PM.ingredient("pm-acetic-acid", 10, "fluid")
    },
    results =
    {
      PM.product("pm-1-3-5-oxadiazine-NON-host"):amount(1):done(),
      PM.product("pm-acetic-acid", "fluid"):amount(0, 10):catalyst(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-phenyllithium",
    enabled = false,
    energy_required = 2,
    categories = {"chemistry"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-liquid-mercury", 25, "fluid"),
      PM.ingredient("pm-lithium-ore", 4),
      PM.ingredient("pm-sodium-sulfite", 5)
    },
    results =
    {
      PM.product("pm-phenyllithium"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-2-phenylpyridine",
    enabled = false,
    energy_required = 4,
    categories = {"pm-moltening"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-phenyllithium", 5),
      PM.ingredient("pm-benzene", 20, "fluid"),
      PM.ingredient("pm-carbon", 10)
    },
    results =
    {
      PM.product("pm-2-phenylpyridine", "fluid"):amount(10):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-iridium-trichloride",
    enabled = false,
    energy_required = 5,
    categories = {"pm-acids"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-iridium-plate", 4),
      PM.ingredient("pm-chlorine", 30, "fluid")
    },
    results =
    {
      PM.product("pm-iridium-trichloride"):amount(6):done()
    }
  },
  {
    type = "recipe",
    name = "pm-tris-2-phenylpyridine-iridium",
    enabled = false,
    energy_required = 30,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-iridium-trichloride", 5),
      PM.ingredient("pm-2-phenylpyridine", 10, "fluid"),
    },
    results =
    {
      PM.product("pm-tris-2-phenylpyridine-iridium"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ethyl-acetate",
    enabled = false,
    energy_required = 2,
    categories = {"chemistry"},
    allow_productivity = true,
    ingredients =
    {
      --should use silicotungstic acid in HM
      PM.ingredient("pm-acetic-acid", 10, "fluid"),
      PM.ingredient("pm-ethylene-gas", 20, "fluid")
    },
    results =
    {
      PM.product("pm-ethyl-acetate", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ir-piq-3-acetate-solution",
    enabled = false,
    energy_required = 4,
    categories = {"chemistry"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-ethyl-acetate", 10, "fluid"),
      PM.ingredient("pm-iridium-trichloride", 12)
    },
    results =
    {
      PM.product("pm-ir-piq-3-acetate-solution", "fluid"):amount(12.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ir-piq-3",
    enabled = false,
    energy_required = 30,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    main_product = "pm-ir-piq-3",
    ingredients =
    {
      PM.ingredient("pm-ir-piq-3-acetate-solution", 12.5, "fluid"),
      PM.ingredient("pm-methanol", 5, "fluid"),
      PM.ingredient("pm-vanadium-oxide-catalyst", 2)
    },
    results =
    {
      PM.product("pm-vanadium-oxide-catalyst"):amount(2):chance(0.25, 1):catalyst(2):done(),
      PM.product("pm-catalyst-container"):amount(2):chance(0, 0.25):catalyst(2):done(),
      PM.product("pm-ir-piq-3"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-light-lube-solar-cell",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/solar-cell.png",
        icon_size = 128,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/light-lubricant.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    energy_required = 4,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-lubricant",
    order = "f",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-cadnium-plate", 2),
      PM.ingredient("pm-glass-pane", 4),
      PM.ingredient("pm-gold-wire", 3),
      PM.ingredient("pm-light-lubricant", 1, "fluid"),
    },
    results =
    {
      PM.product("pm-solar-cell"):amount(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-selenium-logistic-robot",
    enabled = false,
    main_product = "pm-selenium-logistic-robot",
    ingredients =
    {
      PM.ingredient("pm-lithium-logistic-robot", 1),
      PM.ingredient("pm-gyroscope", 1),
      PM.ingredient("pm-selenium-sulfur-battery", 2)
    },
    results =
    {
      PM.product("pm-selenium-logistic-robot"):amount(1):done(),
      PM.product("pm-lithium-ion-battery"):amount(1, 2):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-selenium-construction-robot",
    enabled = false,
    main_product = "pm-selenium-construction-robot",
    ingredients =
    {
      PM.ingredient("pm-lithium-construction-robot", 1),
      PM.ingredient("pm-gyroscope", 1),
      PM.ingredient("pm-selenium-sulfur-battery", 2)
    },
    results =
    {
      PM.product("pm-selenium-construction-robot"):amount(1):done(),
      PM.product("pm-lithium-ion-battery"):amount(1, 2):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sterling-silver-wire",
    enabled = false,
    subgroup = "pm-wires",
    order = "e",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-sterling-silver-plate", 2)
    },
    results =
    {
      PM.product("pm-sterling-silver-wire"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cut-garnet",
    energy_required = 10,
    main_product = "pm-cut-garnet",
    subgroup = "pm-garnet-ptm",
    order = "c",
    enabled = false,
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-saw", 1),
      PM.ingredient("pm-garnet", 12)
    },
    results = 
    {
      PM.product("pm-cut-garnet"):amount(0, 4):done(),
      PM.product("pm-garnet"):amount(2, 6):chance(0.9):catalyst(6):done(),
      PM.product("pm-saw"):amount(1):chance(0.98):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-YAG-laser",
    energy_required = 10,
    categories = {"pm-moltening"},
    subgroup = "pm-garnet-ptm",
    order = "d",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-cut-garnet", 2),
      PM.ingredient("pm-yttrium-ore", 5),
      PM.ingredient("pm-molten-aluminium", 7.5, "fluid")
    },
    results = 
    {
      PM.product("pm-YAG-laser"):amount(2):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-YAG-laser-head",
    energy_required = 5,
    subgroup = "pm-garnet-ptm",
    order = "e",
    enabled = false,
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-YAG-laser", 1),
      PM.ingredient("pm-borosilicate-glass", 6),
      PM.ingredient("pm-indium-wire", 6),
      PM.ingredient("processing-unit", 3),
      PM.ingredient("pm-heavyweight-panelling", 8)
    },
    results = 
    {
      PM.product("pm-YAG-laser-head"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-space-processing-unit",
    enabled = false,
    energy_required = 12,
    categories = {"pm-circuitry"},
    allow_productivity = true,
    ingredients = 
    {
        PM.ingredient("pm-advanced-processing-unit", 1),
        PM.ingredient("pm-fluid-circuit", 2),
        PM.ingredient("pm-aluminium-plate", 6),
        PM.ingredient("pm-polyethylene-plastic", 5),
        PM.ingredient("pm-space-hardened-shielding", 1)
    },
    results =
    {
        PM.product("pm-space-processing-unit"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-tantalum-advanced-processing-breadboard",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/advanced-processing-breadboard.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/tantalum-contacts.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.23
      },
    },
    crafting_machine_tint =
    {
        primary = tints.advanced_processing_breadboard, --south breadboard
        secondary = tints.advanced_processing_breadboard, --north breadboard
        tertiary = tints.phosphoric_acid, --left pipe/container
        quaternary = tints.ferric_chloride --right pipe/container
    },
    energy_required = 9,
    categories = {"pm-circuit-boards"},
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-phosphoric-acid", 7.5, "fluid"),
      PM.ingredient("pm-ferric-chloride", 5, "fluid"),
      PM.ingredient("pm-etched-silicon-wafer", 3),
      PM.ingredient("pm-processing-breadboard", 1),
      PM.ingredient("pm-cadnium-red", 6),
      PM.ingredient("pm-tantalum-contacts", 6)
    },
    results = {
      PM.product("pm-advanced-processing-breadboard"):amount(1):done()
    },
  },
  {
    type = "recipe",
    name = "pm-niobium-advanced-processing-breadboard",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/advanced-processing-breadboard.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/niobium-contacts.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.23
      },
    },
    crafting_machine_tint =
    {
        primary = tints.advanced_processing_breadboard, --south breadboard
        secondary = tints.advanced_processing_breadboard, --north breadboard
        tertiary = tints.phosphoric_acid, --left pipe/container
        quaternary = tints.ferric_chloride --right pipe/container
    },
    energy_required = 9,
    categories = {"pm-circuit-boards"},
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-phosphoric-acid", 7.5, "fluid"),
      PM.ingredient("pm-ferric-chloride", 5, "fluid"),
      PM.ingredient("pm-etched-silicon-wafer", 3),
      PM.ingredient("pm-processing-breadboard", 1),
      PM.ingredient("pm-cadnium-red", 6),
      PM.ingredient("pm-niobium-contacts", 6)
    },
    results = {
      PM.product("pm-advanced-processing-breadboard"):amount(1):done()
    },
  },
  {
    type = "recipe",
    name = "pm-advanced-processing-unit",
    enabled = false,
    energy_required = 12,
    categories = {"pm-circuitry"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-sterling-silver-wire", 3),
        PM.ingredient("pm-advanced-processing-breadboard", 1),
        PM.ingredient("pm-semiconductor", 3),
        PM.ingredient("pm-solder", 4),
        PM.ingredient("pm-transistors", 25),
        PM.ingredient("pm-supercapacitor", 5),
        PM.ingredient("pm-advanced-processing-integrated-circuits", 3)
    },
    results =
    {
        PM.product("pm-advanced-processing-unit"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-gyroscope",
    enabled = false,
    energy_required = 20,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients = 
    {
        PM.ingredient("low-density-structure", 4),
        PM.ingredient("pm-advanced-processing-unit", 2),
        PM.ingredient("pm-rhodium-plate", 6),
        PM.ingredient("pm-light-lubricant", 2.5, "fluid"),
        PM.ingredient("pm-advanced-electric-engine-unit", 1)
    },
    results = 
    {
        PM.product("pm-gyroscope"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-processing-integrated-circuits",
    energy_required = 1,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-etched-silicon-wafer", 1),
      PM.ingredient("pm-germanium-ore", 4),
      PM.ingredient("pm-tungsten-plate", 2),
      PM.ingredient("pm-gallium-arsenide", 3),
      PM.ingredient("pm-sterling-silver-wire", 3),
    },
    results =
    {
      PM.product("pm-advanced-processing-integrated-circuits"):amount(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-speed-module-5",
    enabled = false,
    energy_required = 30,
    subgroup = "pm-speed",
    order = "e",
    ingredients =
    {
      PM.ingredient("pm-cobalt-blue", 5),
      PM.ingredient("speed-module-2", 1),
      PM.ingredient("pm-advanced-speed-module-light", 1),
      PM.ingredient("pm-advanced-processing-unit", 9),
      PM.ingredient("processing-unit", 9)
    },
    results =
    {
      PM.product("pm-speed-module-5"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-efficiency-module-5",
    enabled = false,
    energy_required = 30,
    subgroup = "pm-efficiency",
    order = "e",
    ingredients =
    {
      PM.ingredient("pm-chrome-green", 5),
      PM.ingredient("efficiency-module-2", 1),
      PM.ingredient("pm-advanced-efficiency-module-light", 1),
      PM.ingredient("pm-advanced-processing-unit", 9),
      PM.ingredient("processing-unit", 9)
    },
    results =
    {
      PM.product("pm-efficiency-module-5"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-productivity-module-5",
    enabled = false,
    energy_required = 30,
    subgroup = "pm-productivity",
    order = "e",
    ingredients =
    {
      PM.ingredient("pm-cadnium-red", 5),
      PM.ingredient("productivity-module-2", 1),
      PM.ingredient("pm-advanced-productivity-module-light", 1),
      PM.ingredient("pm-advanced-processing-unit", 9),
      PM.ingredient("processing-unit", 9)
    },
    results =
    {
      PM.product("pm-productivity-module-5"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-supercapacitor",
    enabled = false,
    energy_required = 6,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients = 
    {
        PM.ingredient("pm-lithium-ion-battery", 1),
        PM.ingredient("pm-polyethylene-plastic", 5),
        PM.ingredient("pm-nickel-plate", 3),
        PM.ingredient("pm-cobalt-plate", 3),
        PM.ingredient("pm-graphene", 2),
        PM.ingredient("pm-industrial-noble-gas", 15, "fluid")
    },
    results =
    {
        PM.product("pm-supercapacitor"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cobalt-manganese-bromide-catalyst",
    enabled = false,
    energy_required = 3,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-catalyst-container", 1),
        PM.ingredient("pm-cobalt-plate", 4),
        PM.ingredient("pm-manganese-plate", 4),
        PM.ingredient("pm-hydrogen-bromide", 7.5, "fluid")
    },
    results = 
    {
        PM.product("pm-cobalt-manganese-bromide-catalyst"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-terephthaltic-acid",
    enabled = false,
    energy_required = 6,
    categories = {"pm-acids"},
    allow_productivity = true,
    main_product = "pm-terephthaltic-acid",
    ingredients =
    {
        PM.ingredient("pm-p-xylene", 7.5, "fluid"),
        PM.ingredient("pm-cobalt-manganese-bromide-catalyst", 2),
        PM.ingredient("pm-nitric-acid", 15, "fluid")
    },
    results = 
    {
        PM.product("pm-terephthaltic-acid", "fluid"):amount(10):done(),
        PM.product("pm-cobalt-manganese-bromide-catalyst"):amount(2):catalyst(2):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-dimethyl-terephthalate",
    enabled = false,
    energy_required = 6,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-dimethyl-terephthalate",
    ingredients =
    {
        PM.ingredient("pm-terephthaltic-acid", 10, "fluid"),
        PM.ingredient("pm-methanol", 30, "fluid"),
    },
    results =
    {
        PM.product("pm-dimethyl-terephthalate", "fluid"):amount(15):done(),
        PM.product("pm-methanol", "fluid"):amount(15):catalyst(15):done()
    }
  },
  {
    type = "recipe",
    name = "pm-polyethylene-terephthalate",
    enabled = false,
    energy_required = 4.5,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-polyethylene-terephthalate",
    ingredients =
    {
        PM.ingredient("pm-dimethyl-terephthalate", 7.5, "fluid"),
        PM.ingredient("pm-ethylene-glycol", 30, "fluid"),
        PM.ingredient("pm-yttrium-catalyst", 2)
    },
    results =
    {
        PM.product("pm-methanol", "fluid"):amount(10):done(),
        PM.product("pm-polyethylene-terephthalate"):amount(5):done(),
        PM.product("pm-yttrium-catalyst"):amount(2):chance(0.1, 1):catalyst(2):done(),
        PM.product("pm-catalyst-container"):amount(2):chance(0, 0.1):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-mylar",
    enabled = false,
    energy_required = 3,
    categories = {"pm-molding"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-polyethylene-terephthalate", 5),
        PM.ingredient("pm-o-xylene", 10, "fluid"),
        PM.ingredient("pm-plastic-pellets", 5)
    },
    results = 
    {
        PM.product("pm-mylar"):amount(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-silicon-carbide",
    enabled = false,
    energy_required = 18,
    categories = {"pm-moltening"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-carbon", 12),
        PM.ingredient("pm-industrial-grade-silicon-ore", 3),
        PM.ingredient("steam", 50, "fluid")
    },
    results = 
    {
        PM.product("pm-silicon-carbide"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-graphite",
    enabled = false,
    energy_required = 36,
    categories = {"pm-moltening"},
    allow_productivity = true,
    main_product = "pm-graphite",
    ingredients = 
    {
        PM.ingredient("pm-silicon-carbide", 3),
        PM.ingredient("pm-molten-tungsten", 10, "fluid")
    },
    results = 
    {
        PM.product("pm-graphite"):amount(4):done(),
        PM.product("pm-molten-tungsten", "fluid"):amount(10):catalyst(10):done(),
        PM.product("pm-ferrosilicon"):amount(2):chance(0.66):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-graphene",
    enabled = false,
    energy_required = 9,
    categories = {"pm-crystallisation"},
    allow_productivity = true,
    main_product = "pm-graphene",
    ingredients =
    {
        PM.ingredient("pm-graphite", 2),
        PM.ingredient("pm-lithium-chloride", 4),
        PM.ingredient("pm-light-coolant", 15, "fluid", 1),
        PM.ingredient("pm-molten-potassium-salts", 20, "fluid", 2)
    },
    results =
    {
        PM.product("pm-hot-light-coolant", "fluid"):amount(15):catalyst(15):index(1):done(),
        PM.product("pm-graphene"):amount(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-silicon-on-sapphire",
    enabled = false,
    energy_required = 6,
    categories = {"pm-crystallisation"},
    allow_productivity = true,
    main_product = "pm-silicon-on-sapphire",
    ingredients =
    {
        PM.ingredient("pm-silicon-wafer", 3),
        PM.ingredient("pm-silane", 7.5, "fluid", 2),
        PM.ingredient("pm-sapphire-dust", 12),
        PM.ingredient("pm-aluminium-plate", 2),
        PM.ingredient("pm-light-coolant", 15, "fluid", 1),
    },
    results =
    {
        PM.product("pm-hot-light-coolant", "fluid"):amount(15):catalyst(15):index(1):done(),
        PM.product("pm-silicon-on-sapphire"):amount(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-space-hardened-shielding",
    enabled = false,
    energy_required = 9,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-silicon-on-sapphire", 4),
        PM.ingredient("pm-silicon-carbide", 3),
        PM.ingredient("pm-radiation-resistant-panelling", 8),
        PM.ingredient("pm-light-coolant", 15, "fluid"),
    },
    results =
    {
        PM.product("pm-space-hardened-shielding"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-isogrid-crucible",
    enabled = false,
    energy_required = 7.5,
    ingredients =
    {
        PM.ingredient("pm-crucible", 2),
        PM.ingredient("pm-arsenic-ore", 3),
        PM.ingredient("pm-antimony-ore", 3),
        PM.ingredient("copper-plate", 6),
        PM.ingredient("pm-magnesium-oxide", 4)
    },
    results =
    {
        PM.product("pm-isogrid-crucible"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-high-density-structure",
    enabled = false,
    energy_required = 15,
    categories = {"pm-advanced-crafting-with-fluid"},
    allow_productivity = true,
    main_product = "pm-high-density-structure",
    ingredients =
    {
        PM.ingredient("pm-isogrid-crucible", 2),
        PM.ingredient("pm-molten-high-density-structure-mixture", 15, "fluid"),
        PM.ingredient("pm-industrial-noble-gas", 30, "fluid")
    },
    results =
    {
        PM.product("pm-high-density-structure"):amount(2):done(),
        PM.product("pm-isogrid-crucible"):amount(2):chance(0.85):catalyst(2):done(),
        PM.product("pm-industrial-noble-gas", "fluid"):amount(15):catalyst(15):done()
    }
  },
  {
    type = "recipe",
    name = "pm-selenium-sulfur-battery-mk2-equipment",
    enabled = false,
    energy_required = 15,
    ingredients =
    {
      PM.ingredient("pm-selenium-sulfur-battery-equipment", 4),
      PM.ingredient("pm-advanced-productivity-module-light", 1),
      PM.ingredient("low-density-structure", 3),
      PM.ingredient("pm-advanced-processing-unit", 4),
      PM.ingredient("advanced-circuit", 2)
    },
    results =
    {
      PM.product("pm-selenium-sulfur-battery-mk2-equipment"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-geothermal-drilling-fluid",
    enabled = false,
    energy_required = 6,
    categories = {"pm-mixing"},
    ingredients =
    {
        PM.ingredient("water", 50, "fluid"),
        PM.ingredient("pm-diesel", 30, "fluid"),
        PM.ingredient("pm-bauxite-powder", 8),
        PM.ingredient("pm-calcium-ore", 4)
    },
    results =
    {
        PM.product("pm-geothermal-drilling-fluid", "fluid"):amount(45):done()
    }
  },
  {
    type = "recipe",
    name = "pm-geothermal-bore-mk1",
    enabled = false,
    energy_required = 3,
    ingredients = 
    {
        PM.ingredient("pm-heavyweight-framing", 6),
        PM.ingredient("pm-heating-plating", 4),
        PM.ingredient("pm-solid-lubricant", 3)
    },
    results = 
    {
        PM.product("pm-geothermal-bore-mk1"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-geothermal-bore-mk2",
    enabled = false,
    energy_required = 3,
    categories = {"crafting-with-fluid"},
    ingredients = 
    {
        PM.ingredient("pm-geothermal-bore-mk1", 1),
        PM.ingredient("pm-aluminium-plate", 2),
        PM.ingredient("pm-brass-plate", 3),
        PM.ingredient("pm-heavy-lubricant", 2.5, "fluid")
    },
    results = 
    {
        PM.product("pm-geothermal-bore-mk2"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-speed-module-6",
    enabled = false,
    energy_required = 60,
    subgroup = "pm-speed",
    order = "f",
    ingredients =
    {
      PM.ingredient("pm-YInMn-blue", 5),
      PM.ingredient("speed-module-3", 1),
      PM.ingredient("pm-advanced-speed-module-light", 1),
      PM.ingredient("pm-space-processing-unit", 10),
    },
    results =
    {
      PM.product("pm-speed-module-6"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-efficiency-module-6",
    enabled = false,
    energy_required = 60,
    subgroup = "pm-efficiency",
    order = "f",
    ingredients =
    {
      PM.ingredient("pm-phthalo-green", 5),
      PM.ingredient("efficiency-module-3", 1),
      PM.ingredient("pm-advanced-efficiency-module-light", 1),
      PM.ingredient("pm-space-processing-unit", 10),
    },
    results =
    {
      PM.product("pm-efficiency-module-6"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-productivity-module-6",
    enabled = false,
    energy_required = 60,
    subgroup = "pm-productivity",
    order = "f",
    ingredients =
    {
      PM.ingredient("pm-cerium-sulfide-red", 5),
      PM.ingredient("productivity-module-3", 1),
      PM.ingredient("pm-advanced-productivity-module-light", 1),
      PM.ingredient("pm-space-processing-unit", 10),
    },
    results =
    {
      PM.product("pm-productivity-module-6"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-drilling-fluid",
    enabled = false,
    energy_required = 10,
    categories = {"pm-mixing"},
    allow_productivity = true,
    ingredients = 
    {
        PM.ingredient("pm-light-lubricant", 12.5, "fluid"),
        PM.ingredient("pm-acetone", 25, "fluid"),
        PM.ingredient("pm-diesel", 50, "fluid"),
        PM.ingredient("pm-acidic-water", 100, "fluid"),
        PM.ingredient("pm-potassium-permanganate", 6),
        PM.ingredient("pm-barium-ore", 5),
        PM.ingredient("pm-graphene", 3),
        PM.ingredient("pm-calcium-ore", 8),
        PM.ingredient("pm-bauxite-powder", 6)
    },
    results = 
    {
        PM.product("pm-drilling-fluid", "fluid"):amount(50):done()
    }
  },
  {
    type = "recipe",
    name = "pm-nitrobenzene-mixed-acid",
    enabled = false,
    energy_required = 6,
    categories = {"pm-mixing"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("sulfuric-acid", 8, "fluid"),
        PM.ingredient("pm-burning-oil", 10, "fluid"),
        PM.ingredient("water", 20, "fluid")
    },
    results =
    {
        PM.product("pm-nitrobenzene-mixed-acid", "fluid"):amount(20):done()
    }
  },
  {
    type = "recipe",
    name = "pm-nitrobenzene",
    crafting_machine_tint =
    {
        primary = {0.7, 0.7, 0.85},
    },
    enabled = false,
    energy_required = 4,
    categories = {"pm-mixing"},
    allow_productivity = true,
    main_product = "pm-nitrobenzene",
    ingredients =
    {
        PM.ingredient("pm-nitrobenzene-mixed-acid", 10, "fluid"),
        PM.ingredient("pm-benzene", 10, "fluid"),
        PM.ingredient("pm-nitric-acid", 5, "fluid"),
        PM.ingredient("pm-iodine", 3)
    },
    results =
    {
        PM.product("pm-nitrobenzene", "fluid"):amount(40):done(),
        PM.product("pm-iodine"):amount(1, 3):catalyst(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-nitrobenzene-to-burning-oil",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/burning-oil.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/nitrobenzene.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    crafting_machine_tint =
    {
        primary = {0.91, 0.502, 0.224},
        secondary =  {0.7, 0.7, 0.85},
        tertiary = {0.91, 0.502, 0.224, 0.5},
        quaternary = {0.7, 0.7, 0.85}
    },
    enabled = false,
    energy_required = 2,
    categories = {"chemistry"},
    subgroup = "pm-burning-oil",
    order = "h",
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-nitrobenzene", 10, "fluid"),
        PM.ingredient("solid-fuel", 2)
    },
    results = 
    {
        PM.product("pm-burning-oil", "fluid"):amount(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ferrite-magnet",
    enabled = false,
    energy_required = 4,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("iron-plate", 4),
        PM.ingredient("pm-strontium-ore", 2),
        PM.ingredient("pm-molten-manganese", 2.5, "fluid"),
        PM.ingredient("pm-carbon", 6)
    },
    results =
    {
        PM.product("pm-ferrite-magnet"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-monazite-chunks",
    enabled = false,
    energy_required = 6,
    categories = {"pm-acids"},
    allow_productivity = true,
    main_product = "pm-monazite-chunks",
    ingredients =
    {
        PM.ingredient("pm-lanthanum-ore", 14),
        PM.ingredient("pm-chromic-acid", 50, "fluid")
    },
    results =
    {
        PM.product("pm-monazite-chunks"):amount(12):done(),
        PM.product("pm-holmium-fluoride"):amount(1):chance(0.1):done(),
        PM.product("pm-holmium-chloride"):amount(1):chance(0.1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-crushed-monazite",
    enabled = false,
    energy_required = 4,
    categories = {"pm-crushing"},
    allow_productivity = true,
    crafting_machine_tint = 
    {
        primary = {0.78, 0.725, 0.533}
    },
    ingredients =
    {
        PM.ingredient("pm-monazite-chunks", 6)
    },
    results =
    {
        PM.product("pm-crushed-monazite"):amount(12, 18):done()
    }
  },
  {
    type = "recipe",
    name = "pm-low-seperated-monazite",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/lightly-seperated-monazite.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ferrite-magnet.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 6,
    categories = {"centrifuging"},
    allow_productivity = true,
    main_product = "pm-low-seperated-monazite",
    ingredients =
    {
        PM.ingredient("pm-crushed-monazite", 16),
        PM.ingredient("pm-ferrite-magnet", 1)
    },
    results =
    {
        PM.product("pm-low-seperated-monazite"):amount(15):done(),
        PM.product("stone"):amount(2, 6):done(),
        PM.product("pm-ferrite-magnet"):amount(1):chance(0.6):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-medium-seperated-monazite",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/medium-seperated-monazite.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ferrite-magnet.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 8,
    categories = {"centrifuging"},
    allow_productivity = true,
    main_product = "pm-medium-seperated-monazite",
    ingredients =
    {
        PM.ingredient("pm-low-seperated-monazite", 15),
        PM.ingredient("pm-ferrite-magnet", 2)
    },
    results =
    {
        PM.product("pm-medium-seperated-monazite"):amount(14):done(),
        PM.product("pm-ferrite-magnet"):amount(2):chance(0.7):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-high-seperated-monazite",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/highly-seperated-monazite.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ferrite-magnet.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 10,
    categories = {"centrifuging"},
    allow_productivity = true,
    main_product = "pm-high-seperated-monazite",
    ingredients =
    {
        PM.ingredient("pm-medium-seperated-monazite", 14),
        PM.ingredient("pm-ferrite-magnet", 3)
    },
    results =
    {
        PM.product("pm-high-seperated-monazite"):amount(12):done(),
        PM.product("pm-ferrite-magnet"):amount(3):chance(0.8):catalyst(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-pure-monazite",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/pure-monazite.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ferrite-magnet.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 12,
    categories = {"centrifuging"},
    allow_productivity = true,
    main_product = "pm-pure-monazite",
    ingredients =
    {
        PM.ingredient("pm-high-seperated-monazite", 12),
        PM.ingredient("pm-ferrite-magnet", 4)
    },
    results =
    {
        PM.product("pm-pure-monazite"):amount(10):done(),
        PM.product("pm-ferrite-magnet"):amount(4):chance(0.9):catalyst(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-neodymium-low-seperated-monazite",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/lightly-seperated-monazite.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/neodymium-magnet.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 6,
    categories = {"centrifuging"},
    subgroup = "pm-monazite-la",
    order = "ha",
    allow_productivity = true,
    ingredients = 
    {
        PM.ingredient("pm-crushed-monazite", 16),
        PM.ingredient("pm-neodymium-magnet", 1)
    },
    results = 
    {
        PM.product("pm-low-seperated-monazite"):amount(15):done(),
        PM.product("stone"):amount(2, 6):done(),
        PM.product("pm-yttrium-ore"):amount(1, 3):chance(0.45):done(),
        PM.product("pm-neodymium-magnet"):amount(1):chance(0.93):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-neodymium-high-seperated-monazite",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/highly-seperated-monazite.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/neodymium-magnet.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 8,
    categories = {"centrifuging"},
    subgroup = "pm-monazite-la",
    order = "hb",
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-low-seperated-monazite", 15),
        PM.ingredient("pm-neodymium-magnet", 2)
    },
    results =
    {
        PM.product("pm-high-seperated-monazite"):amount(14):done(),
        PM.product("pm-neodymium-magnet"):amount(2):chance(0.96):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-neodymium-pure-monazite",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/pure-monazite.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/neodymium-magnet.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 10,
    categories = {"centrifuging"},
    subgroup = "pm-monazite-la",
    order = "hc",
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-high-seperated-monazite", 14),
        PM.ingredient("pm-neodymium-magnet", 3)
    },
    results =
    {
        PM.product("pm-pure-monazite"):amount(12):done(),
        PM.product("pm-trace-thorium"):amount(1, 2):chance(0.75):done(),
        PM.product("pm-neodymium-magnet"):amount(3):chance(0.99):catalyst(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-pure-bastnasite",
    energy_required = 6,
    enabled = false,
    categories = {"pm-acids"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-lanthanum-ore", 14),
        PM.ingredient("pm-chromic-acid", 50, "fluid"),
        PM.ingredient("pm-hydrogen-flouride", 2.5, "fluid")
    },
    results =
    {
        PM.product("pm-pure-bastnasite"):amount(12):done()
    }
  },
  {
    type = "recipe",
    name = "pm-leached-bastnasite",
    energy_required = 12,
    enabled = false,
    categories = {"pm-mixing"},
    allow_productivity = true,
    main_product = "pm-leached-bastnasite",
    ingredients =
    {
        PM.ingredient("pm-pure-bastnasite", 12),
        PM.ingredient("pm-hydrochloric-acid", 25, "fluid"),
        PM.ingredient("pm-carbon-dioxide-gas", 30, "fluid"),
        PM.ingredient("sulfuric-acid", 12.5, "fluid")
    },
    results =
    {
        PM.product("pm-leached-bastnasite"):amount(10):done(),
        PM.product("pm-calcium-chloride"):amount(0, 4):done(),
    }
  },
  {
   type = "recipe",
   name = "pm-roasted-bastnasite",
   energy_required = 16,
   enabled = false,
   categories = {"pm-moltening"}, --should be in one the new furnaces
   allow_productivity = true,
   main_product = "pm-roasted-bastnasite",
   ingredients =
   {
       PM.ingredient("pm-leached-bastnasite", 10),
       PM.ingredient("pm-trichlorosilane", 7.5, "fluid")
   },
   results =
   {
       PM.product("pm-roasted-bastnasite"):amount(8):done(),
       PM.product("pm-patina"):amount(1, 3):done(),
       PM.product("pm-ferrosilicon"):amount(1):chance(0.66):done()
   }
  },
  {
    type = "recipe",
    name = "pm-o-phenylenediamine",
    enabled = false,
    energy_required = 6,
    categories = {"oil-processing"},
    allow_productivity = true,
    main_product = "pm-o-phenylenediamine",
    ingredients =
    {
        PM.ingredient("pm-nitrobenzene", 15, "fluid"),
        PM.ingredient("pm-ammonia-gas", 30, "fluid"),
        PM.ingredient("pm-yttrium-catalyst", 2)
    },
    results = 
    {
        PM.product("pm-o-phenylenediamine", "fluid"):amount(20):done(),
        PM.product("pm-ammonia-gas", "fluid"):amount(15):catalyst(15):done(),
        PM.product("pm-yttrium-catalyst"):amount(2):chance(0.25, 1):catalyst(2):done(),
        PM.product("pm-catalyst-container"):amount(2):chance(0, 0.25):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-1-10-phenanthroline",
    enabled = false,
    energy_required = 24,
    categories = {"chemistry"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-o-phenylenediamine", 20, "fluid"),
        PM.ingredient("pm-ethylene-glycol", 40, "fluid"),
        PM.ingredient("pm-arsenic-ore", 3)
    },
    results =
    {
        PM.product("pm-1-10-phenanthroline", "fluid"):amount(30):done()
    }
  },
  {
    type = "recipe",
    name = "pm-promethium-advanced-speed-module-light",
    enabled = false,
    energy_required = 30,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-speed-module-light", 2),
      PM.ingredient("pm-1-3-5-oxadiazine-NON-host", 6),
      PM.ingredient("pm-promethium-147", 4),
      PM.ingredient("pm-borosilicate-glass", 5),
    },
    results = 
    {
      PM.product("pm-advanced-speed-module-light"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-promethium-advanced-efficiency-module-light",
    enabled = false,
    energy_required = 30,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-efficiency-module-light", 2),
      PM.ingredient("pm-tris-2-phenylpyridine-iridium", 6),
      PM.ingredient("pm-promethium-147", 4),
      PM.ingredient("pm-borosilicate-glass", 5),
    },
    results = 
    {
      PM.product("pm-advanced-efficiency-module-light"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-promethium-advanced-productivity-module-light",
    enabled = false,
    energy_required = 30,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-productivity-module-light", 2),
      PM.ingredient("pm-ir-piq-3", 6),
      PM.ingredient("pm-promethium-147", 4),
      PM.ingredient("pm-borosilicate-glass", 5),
    },
    results = 
    {
      PM.product("pm-advanced-productivity-module-light"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-promethium-module-speed-light",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/speed-module-light.png",
        icon_size = 64
      },
    },
    energy_required = 5,
    subgroup = "pm-borosilicate-glassing",
    order = "ia",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-borosilicate-glass", 8),
      PM.ingredient("pm-indium-wire", 8),
      PM.ingredient("pm-promethium-147", 2),
      PM.ingredient("pm-gallium-nitride", 6),
    },
    results =
    {
      PM.product("pm-speed-module-light"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-promethium-module-efficiency-light",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/efficiency-module-light.png",
        icon_size = 64
      },
    },
    energy_required = 5,
    enabled = false,
    subgroup = "pm-borosilicate-glassing",
    order = "ja",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-borosilicate-glass", 8),
      PM.ingredient("pm-indium-wire", 8),
      PM.ingredient("pm-promethium-147", 2),
      PM.ingredient("pm-gallium-arsenide", 6),
    },
    results =
    {
      PM.product("pm-efficiency-module-light"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-promethium-module-productivity-light",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/productivity-module-light.png",
        icon_size = 64
      },
    },
    energy_required = 5,
    enabled = false,
    subgroup = "pm-borosilicate-glassing",
    order = "ka",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-borosilicate-glass", 8),
      PM.ingredient("pm-indium-wire", 8),
      PM.ingredient("pm-promethium-147", 2),
      PM.ingredient("pm-aluminium-gallium-indium-phosphide", 6),
    },
    results =
    {
      PM.product("pm-productivity-module-light"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-asteroid-piledriver",
    enabled = false,
    energy_reqiured = 7.5,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-high-density-structure", 5),
        PM.ingredient("pm-brass-plate", 10),
        PM.ingredient("pm-light-lubricant", 25, "fluid"),
        PM.ingredient("rocket-fuel", 4)
    },
    results =
    {
        PM.product("pm-asteroid-piledriver"):amount(1):done()
    }
  },
--[[  {
    type = "recipe",
    name = "pm-undifferentiated-asteroid-miner",
    enabled = false,
    energy_required = 15,
    ingredients =
    {
        PM.ingredient("pm-asteroid-piledriver", 1),
        PM.ingredient("pm-solar-panel-3", 20),
        PM.ingredient("pm-liquid-rocket-fuel-tank", 5),
        PM.ingredient("pm-liquid-rocket-oxidiser-tank", 5),
        PM.ingredient("pm-gyroscope", 1),
        PM.ingredient("pm-advanced-YAG-laser", 1),
        PM.ingredient("pm-heat-shielding", 6),
        PM.ingredient("pm-selenium-sulfur-battery", 10),
        PM.ingredient("pm-RTG", 1),
        PM.ingredient("pm-rocket-control-unit", 5)
    },
    results =
    {
        PM.ingredient("pm-undifferentiated-asteroid-miner", 1)
    }
  },
  {
    type = "recipe",
    name = "pm-transition-metal-asteroid-miner",
    enabled = false,
    energy_required = 15,
    ingredients =
    {
        PM.ingredient("pm-undifferentiated-asteroid-miner", 1),
        PM.ingredient("pm-space-processing-unit", 6),
        PM.ingredient("pm-transition-metal-ore", 15)
    },
    results = 
    {
        PM.product("pm-transition-metal-asteroid-miner"):amount(1):done()
    }
  }--]]
  {
    type = "recipe",
    name = "pm-advanced-YAG-laser",
    energy_required = 20,
    categories = {"pm-moltening"},
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-YAG-laser", 4),
        PM.ingredient("pm-holmium-plate", 8),
        PM.ingredient("pm-thulium", 4),
        PM.ingredient("pm-dysprosium-plate", 3)
    },
    results =
    {
      PM.product("pm-advanced-YAG-laser"):amount(4):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-YAG-laser-head",
    energy_required = 5,
    categories = {"crafting-with-fluid"},
    enabled = false,
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-advanced-YAG-laser", 1),
      PM.ingredient("pm-borosilicate-glass", 6),
      PM.ingredient("pm-sterling-silver-wire", 4),
      PM.ingredient("pm-advanced-processing-unit", 2),
      PM.ingredient("pm-heavyweight-panelling", 8),
      PM.ingredient("pm-industrial-noble-gas", 15, "fluid"),
      PM.ingredient("pm-liquid-silicone", 5, "fluid")
    },
    results = 
    {
      PM.product("pm-advanced-YAG-laser-head"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-light-noble-gas-mixture",
    energy_required = 12,
    enabled = false,
    categories = {"pm-mixing"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-helium-gas", 30, "fluid"),
        PM.ingredient("pm-neon-gas", 25, "fluid"),
        PM.ingredient("pm-argon-gas", 20, "fluid")
    },
    results =
    {
        PM.product("pm-light-noble-gas-mixture", "fluid"):amount(40):done()
    }
  },
  {
    type = "recipe",
    name = "pm-heavy-noble-gas-mixture",
    energy_required = 12,
    enabled = false,
    categories = {"pm-mixing"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-krypton-gas", 15, "fluid"),
        PM.ingredient("pm-xenon-gas", 10, "fluid"),
        PM.ingredient("pm-radon-gas", 5, "fluid")
    },
    results =
    {
        PM.product("pm-heavy-noble-gas-mixture", "fluid"):amount(40):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cerium-sulfide-red",
    energy_required = 6,
    enabled = false,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-cadnium-red", 6),
        PM.ingredient("pm-cerium-plate", 9),
        PM.ingredient("sulfur", 18),
        PM.ingredient("pm-carbon-dioxide-gas", 20, "fluid")
    },
    results =
    {
        PM.product("pm-cerium-sulfide-red"):amount(8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-phthalo-green",
    energy_required = 6,
    enabled = false,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-chrome-green", 6),
        PM.ingredient("copper-plate", 18),
        PM.ingredient("pm-hydrogen-gas", 15, "fluid"),
        PM.ingredient("pm-nitrogen-gas", 15, "fluid"),
        PM.ingredient("pm-carbon", 12)
    },
    results =
    {
        PM.product("pm-phthalo-green"):amount(8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-YInMn-blue",
    energy_required = 6,
    enabled = false,
    ingredients =
    {
        PM.ingredient("pm-cobalt-blue", 6),
        PM.ingredient("pm-manganese-plate", 12),
        PM.ingredient("pm-yttrium-ore", 10),
        PM.ingredient("pm-indium-plate", 8),
    },
    results =
    {
        PM.product("pm-YInMn-blue"):amount(8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ReBCO-mixture",
    enabled = false,
    energy_required = 15,
    categories = {"pm-crushing"},
    allow_productivity = true,
    crafting_machine_tint = 
    {
        primary = {0.471, 0.212, 0.098}
    },
    ingredients = 
    {
        PM.ingredient("pm-copper-powder", 16),
        PM.ingredient("pm-barium-ore", 6),
        PM.ingredient("pm-yttrium-ore", 3)
    },
    results = 
    {
        PM.product("pm-ReBCO-mixture"):amount(15):done()
    }
  },
  {
    type = "recipe",
    name = "pm-superconducting-ReBCO",
    enabled = false,
    energy_required = 15,
    categories = {"pm-cryogenics"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-ReBCO", 2),
        PM.ingredient("pm-hypercoolant", 15, "fluid"),
        PM.ingredient("pm-polyethylene-plastic", 4)
    },
    results =
    {
        PM.product("pm-superconducting-ReBCO"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-neodymium-magnet-alloy",
    crafting_machine_tint =
    {
        primary = {0.616, 0.757, 0.839},
    },
    enabled = false,
    energy_required = 18,
    categories = {"pm-blast-smelting"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-neodymium-plate", 6),
        PM.ingredient("iron-plate", 18),
        PM.ingredient("pm-samarium", 4),
        PM.ingredient("pm-praseodymium", 4),
        PM.ingredient("pm-molten-cobalt", 7.5, "fluid")
    },
    results =
    {
        PM.product("pm-molten-neodymium-magnet-alloy", "fluid"):amount(10):done()
    }
    },
    {
        type = "recipe",
        name = "pm-cooled-neodymium-magnet-block",
        enabled = false,
        energy_required = 18,
        categories = {"pm-coldening"},
        main_product = "pm-cooled-neodymium-magnet-block",
        ingredients =
        {
            PM.ingredient("pm-crucible", 2),
            PM.ingredient("pm-filled-flux-container", 3),
            PM.ingredient("pm-molten-neodymium-magnet-alloy", 10, "fluid")
        },
        results =
        {
            PM.product("pm-cooled-neodymium-magnet-block"):amount(2):done(),
            PM.product("pm-flux-container"):amount(3):chance(0.66):catalyst(3):done()
        }
    },
    {
        type = "recipe",
        name = "pm-neodymium-magnet-block",
        enabled = false,
        energy_required = 27,
        categories = {"crafting-with-fluid"},
        main_product = "pm-neodymium-magnet-block",
        ingredients =
        {
            PM.ingredient("pm-cooled-neodymium-magnet-block", 4),
            PM.ingredient("pm-boron", 45, "fluid")
        },
        results =
        {
            PM.product("pm-neodymium-magnet-block"):amount(4):done(),
            PM.product("pm-crucible"):amount(4):chance(0.75):done(),
        }
    },
    {
        type = "recipe",
        name = "pm-neodymium-magnet",
        enabled = false,
        energy_required = 27,
        main_product = "pm-neodymium-magnet",
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-neodymium-magnet-block", 2),
            PM.ingredient("pm-ferrite-magnet", 4),
            PM.ingredient("pm-saw", 2)
        },
        results =
        {
            PM.product("pm-neodymium-magnet"):amount(4):done(),
            PM.product("pm-saw"):amount(2):catalyst():chance(0.9):done(),
            PM.product("pm-ferrite-magnet"):amount(4):catalyst(4):done()
        }
    },
    {
    type = "recipe",
    name = "pm-molten-low-density-structure",
    enabled = false,
    energy_required = 15,
    categories = {"pm-advanced-crafting-with-fluid"},
    subgroup = "pm-density-structures", 
    order = "h",
    allow_productivity = true,
    main_product = "low-density-structure",
    ingredients =
    {
        PM.ingredient("pm-isogrid-crucible", 2),
        PM.ingredient("pm-molten-low-density-structure-mixture", 15, "fluid"),
        PM.ingredient("pm-antimony-ore", 9),
        PM.ingredient("pm-polytetrafluoroethylene", 8),
        PM.ingredient("pm-industrial-noble-gas", 30, "fluid")
    },
    results =
    {
        PM.product("low-density-structure"):amount(2):done(),
        PM.product("pm-isogrid-crucible"):amount(2):chance(0.85):catalyst(2):done(),
        PM.product("pm-industrial-noble-gas", "fluid"):amount(15):catalyst(15):done()
    }
  },
  {
    type = "recipe",
    name = "pm-copper-heat-pump",
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-copper-heating-coil", 1),
        PM.ingredient("pm-light-coolant", 2.5, "fluid"),
        PM.ingredient("pm-helium-gas", 5, "fluid"),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("pm-stainless-steel-alloy", 4),
        PM.ingredient("pm-erbium-plate", 3),
        PM.ingredient("pm-advanced-electric-engine-unit", 1)
    },
    results = 
    {
        PM.product("pm-copper-heat-pump"):amount(1):done();
    }
  },
  {
    type = "recipe",
    name = "pm-aluminium-heat-pump",
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-aluminium-heating-coil", 1),
        PM.ingredient("pm-light-coolant", 2.5, "fluid"),
        PM.ingredient("pm-helium-gas", 5, "fluid"),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("pm-stainless-steel-alloy", 4),
        PM.ingredient("pm-erbium-plate", 3),
        PM.ingredient("pm-advanced-electric-engine-unit", 1)
    },
    results = 
    {
        PM.product("pm-aluminium-heat-pump"):amount(1):done();
    }
  },
  {
    type = "recipe",
    name = "pm-tungsten-heat-pump",
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-tungsten-heating-coil", 1),
        PM.ingredient("pm-light-coolant", 2.5, "fluid"),
        PM.ingredient("pm-helium-gas", 5, "fluid"),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("pm-stainless-steel-alloy", 4),
        PM.ingredient("pm-erbium-plate", 3),
        PM.ingredient("pm-advanced-electric-engine-unit", 1)
    },
    results = 
    {
        PM.product("pm-tungsten-heat-pump"):amount(1):done();
    }
  },
  {
    type = "recipe",
    name = "pm-molybdenum-heat-pump",
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-molybdenum-heating-coil", 1),
        PM.ingredient("pm-light-coolant", 2.5, "fluid"),
        PM.ingredient("pm-helium-gas", 5, "fluid"),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("pm-stainless-steel-alloy", 4),
        PM.ingredient("pm-erbium-plate", 3),
        PM.ingredient("pm-advanced-electric-engine-unit", 1)
    },
    results = 
    {
        PM.product("pm-molybdenum-heat-pump"):amount(1):done();
    }
  },
  {
    type = "recipe",
    name = "pm-gold-heat-pump",
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-gold-heating-coil", 1),
        PM.ingredient("pm-light-coolant", 2.5, "fluid"),
        PM.ingredient("pm-helium-gas", 5, "fluid"),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("pm-stainless-steel-alloy", 4),
        PM.ingredient("pm-erbium-plate", 3),
        PM.ingredient("pm-advanced-electric-engine-unit", 1)
    },
    results = 
    {
        PM.product("pm-gold-heat-pump"):amount(1):done();
    }
  },
  {
    type = "recipe",
    name = "pm-inconel-625-heat-pump",
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-inconel-625-heating-coil", 1),
        PM.ingredient("pm-light-coolant", 2.5, "fluid"),
        PM.ingredient("pm-helium-gas", 5, "fluid"),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("pm-stainless-steel-alloy", 4),
        PM.ingredient("pm-erbium-plate", 3),
        PM.ingredient("pm-advanced-electric-engine-unit", 1)
    },
    results = 
    {
        PM.product("pm-inconel-625-heat-pump"):amount(1):done();
    }
  },
  {
    type = "recipe",
    name = "pm-travelling-wave-erbium-amplifier-tube",
    enabled = false,
    energy_required = 20,
    categories = {"crafting-with-fluid"},
    ingredients = 
    {
        PM.ingredient("pm-travelling-wave-amplifier-tube", 1),
        PM.ingredient("pm-erbium-doped-fiberglass", 15),
        PM.ingredient("pm-industrial-noble-gas", 15, "fluid"),
        PM.ingredient("pm-fluid-circuit", 3)
    },
    results = 
    {
        PM.product("pm-travelling-wave-erbium-amplifier-tube"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-biomechanical-cortex",
    enabled = false,
    energy_required = 60,
    categories = {"crafting-with-fluid"},
    ingredients = 
    {
        PM.ingredient("pm-advanced-processing-unit", 3),
        PM.ingredient("pm-agility-bio-module", 1),
        PM.ingredient("pm-strength-bio-module", 1),
        PM.ingredient("pm-health-bio-module", 1),
        PM.ingredient("pm-anti-bacterial-tubing", 25),
        PM.ingredient("pm-polytetrafluoroethylene", 8),
        PM.ingredient("pm-polymethyl-methacrylate", 6),
        PM.ingredient("pm-lightweight-panelling", 20),
        PM.ingredient("pm-light-lubricant", 15, "fluid"),
        PM.ingredient("pm-agar-solution", 60, "fluid"),
    },
    results = 
    {
        PM.product("pm-biomechanical-cortex"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-used-flux-container-filling",
    energy_required = 1.5,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-used-flux-container", 1),
      PM.ingredient("pm-sand", 2),
      PM.ingredient("pm-coke", 1),
      PM.ingredient("pm-flourine", 1)
    },
    results = 
    {
      PM.product("pm-filled-flux-container"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-filled-flux-container",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/filled-flux-container.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/magnesium-oxide.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    energy_required = 3,
    enabled = false,
    subgroup = "pm-catalysts",
    order = "gc",
    ingredients =
    {
      PM.ingredient("pm-flux-container", 2),
      PM.ingredient("pm-sand", 6),
      PM.ingredient("pm-coke", 4),
      PM.ingredient("pm-flourine", 3),
      PM.ingredient("pm-magnesium-carbonate", 2)
    },
    results = 
    {
      PM.product("pm-filled-flux-container"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-used-flux-container-filling",
    energy_required = 1.5,
    enabled = false,
    subgroup = "pm-catalysts",
    order = "gd",
    ingredients =
    {
      PM.ingredient("pm-used-flux-container", 2),
      PM.ingredient("pm-sand", 3),
      PM.ingredient("pm-coke", 2),
      PM.ingredient("pm-flourine", 2),
      PM.ingredient("pm-magnesium-carbonate", 1)
    },
    results = 
    {
      PM.product("pm-filled-flux-container"):amount(2):done()
    }
  },
    {
        type = "recipe",
        name = "pm-heullserloch-magnet-block",
        enabled = false,
        energy_required = 27,
        categories = {"crafting-with-fluid"},
        main_product = "pm-heullserloch-magnet-block",
        ingredients =
        {
            PM.ingredient("pm-cooled-heullserloch-magnet-block", 4),
            PM.ingredient("pm-boron", 45, "fluid")
        },
        results =
        {
            PM.product("pm-heullserloch-magnet-block"):amount(4):done(),
            PM.product("pm-crucible"):amount(4):chance(0.66):done(),
        }
    },
    {
        type = "recipe",
        name = "pm-heullserloch-magnet",
        enabled = false,
        energy_required = 27,
        main_product = "pm-heullserloch-magnet",
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-heullserloch-magnet-block", 2),
            PM.ingredient("pm-neodymium-magnet", 6),
            PM.ingredient("pm-saw", 2)
        },
        results =
        {
            PM.product("pm-heullserloch-magnet"):amount(4):done(),
            PM.product("pm-saw"):amount(2):catalyst():chance(0.9):done(),
            PM.product("pm-neodymium-magnet"):amount(6):catalyst(6):done()
        }
    },
    {
        type = "recipe",
        name = "pm-particle-accelerator-section",
        enabled = false,
        categories = {"crafting-with-fluid"},
        energy_required = 120,
        allow_productivity = true,
        ingredients = 
        {
            PM.ingredient("pm-heullserloch-magnet", 4),
            PM.ingredient("pm-sterling-silver-wire", 24),
            PM.ingredient("copper-cable", 48),
            PM.ingredient("pm-superconducting-ReBCO", 6),
            PM.ingredient("low-density-structure", 8),
            PM.ingredient("pm-high-density-structure", 8),
            PM.ingredient("pm-advanced-electric-engine-unit", 3),
            PM.ingredient("pm-advanced-processing-unit", 10),
            PM.ingredient("pm-heat-shielding", 16),
            PM.ingredient("pm-liquid-silicone", 10, "fluid"),
            PM.ingredient("pm-liquid-helium", 20, "fluid")
        },
        results = 
        {
            PM.product("pm-particle-accelerator-section"):amount(1):done()
        }
    },
    {
        type = "recipe",
        name = "pm-heullserloch-alloy-precursor-scrap-seperation",
        enabled = false,
        categories = {"pm-reverberatory-smelting"},
        energy_required = 40,
        main_product = "pm-combined-ore-slab",
        ingredients = 
        {
            PM.ingredient("pm-heullserloch-alloy-precursor-scrap", 5),
            PM.ingredient("pm-chromic-acid", 50, "fluid")
        },
        results =
        {
            PM.product("pm-combined-ore-slab"):amount(1, 4):done(),
            PM.product("pm-molten-bright-heullserloch-mixture", "fluid"):amount(0.5, 2):chance(0, 0.5):done(),
            PM.product("pm-molten-dark-heullserloch-mixture", "fluid"):amount(0.5, 2):chance(0.5, 1):done(),
        }
    },
    {
      type = "recipe",
      name = "pm-methyl-chloride",
      crafting_machine_tint =
      {
        primary = {0.75, 0.6, 0.5},
        secondary = {0.349, 0.89, 0.345},
        tertiary = {0.349, 0.89, 0.345},
        quarternary = {0.649, 0.89, 0.645}
      },
      enabled = false,
      energy_required = 3,
      categories = {"chemistry"},
      ingredients =
      {
        PM.ingredient("pm-methanol", 5, "fluid"),
        PM.ingredient("pm-hydrochloric-acid", 15, "fluid")
      },
      results =
      {
        PM.product("pm-methyl-chloride", "fluid"):amount(10):done()
      }
    } --[[@as data.RecipePrototype]],
    {
      type = "recipe",
      name = "pm-carbon-tetrachloride-seperation",
      icon_size = 64,
      icon = "__periodic-madness__/graphics/icons/recipes/carbon-tetrachloride-seperation.png",
      crafting_machine_tint = 
      {
        primary = {0.4, 0.6, 0.4},
        secondary = {0.3, 0.3, 0.3},
        tertiary = {0.5, 0.7, 0.5},
        quaternary = {0.5, 0.7, 0.5}
      },
      enabled = false,
      categories = {"chemistry"},
      subgroup = "pm-PTFE-plastic",
      order = "ca",
      ingredients =
      {
        PM.ingredient("pm-hydrogen-gas", 10, "fluid"),
        PM.ingredient("pm-carbon-tetrachloride", 20, "fluid"),
        PM.ingredient("iron-plate", 6) --should be catalyst for hard mode
      },
      results =
      {
        PM.product("pm-chlorine", "fluid"):amount(8, 12):done(),
        PM.product("pm-chloroform", "fluid"):amount(6, 12):done()
      }
    } --[[@as data.RecipePrototype]],
    {
        type = "recipe",
        name = "pm-nitrogen-hypercoolant",
        categories = {"pm-cryogenics"},
        subgroup = "pm-coolant",
        order = "ha",
        energy_required = 16,
        enabled = false,
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-liquid-nitrogen", 5, "fluid"),
            PM.ingredient("pm-light-coolant", 10, "fluid"),
            PM.ingredient("pm-coolant-nanoparticles", 12)
        },
        results =
        {
            PM.product("pm-hypercoolant", "fluid"):amount(10):done()
        }
    },
    {
        type = "recipe",
        name = "pm-hydrogen-hypercoolant",
        categories = {"pm-cryogenics"},
        subgroup = "pm-coolant",
        order = "hb",
        energy_required = 14,
        enabled = false,
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-liquid-hydrogen", 5, "fluid"),
            PM.ingredient("pm-light-coolant", 10, "fluid"),
            PM.ingredient("pm-coolant-nanoparticles", 8)
        },
        results =
        {
            PM.product("pm-hypercoolant", "fluid"):amount(10):done()
        }
    },
    {
        type = "recipe",
        name = "pm-helium-hypercoolant",
        categories = {"pm-cryogenics"},
        subgroup = "pm-coolant",
        order = "hc",
        energy_required = 10,
        enabled = false,
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-liquid-helium", 5, "fluid"),
            PM.ingredient("pm-light-coolant", 10, "fluid"),
            PM.ingredient("pm-coolant-nanoparticles", 6)
        },
        results =
        {
            PM.product("pm-hypercoolant", "fluid"):amount(10):done()
        }
    },
    {
        type = "recipe",
        name = "pm-coolant-nanoparticles",
        enabled = false,
        energy_required = 25,
        categories = {"crafting-with-fluid"},
        main_product = "pm-coolant-nanoparticles",
        ingredients = 
        {
            PM.ingredient("pm-silver-droplets", 15),
            PM.ingredient("pm-graphene", 3),
            PM.ingredient("pm-industrial-noble-gas", 50, "fluid")
        },
        results =
        {
            PM.product("pm-coolant-nanoparticles"):amount(5):done(),
            PM.product("pm-industrial-noble-gas", "fluid"):amount(25):done()
        }
    },
    {
      type = "recipe",
      name = "pm-hypercoolant-graphene",
      icons = 
      {
        {
          icon = "__periodic-madness__/graphics/icons/graphene.png",
          icon_size = 64,
        },
        {
          icon = "__periodic-madness__/graphics/icons/fluids/hypercoolant.png",
          icon_size = 64,
          shift = {8, -8},
          scale = 0.33
        },
      },
      enabled = false,
      energy_required = 6,
      categories = {"pm-crystallisation"},
      allow_productivity = true,
      main_product = "pm-graphene",
      ingredients =
      {
        PM.ingredient("pm-graphite", 2),
        PM.ingredient("pm-lithium-chloride", 4),
        PM.ingredient("pm-hypercoolant", 10, "fluid", 1),
        PM.ingredient("pm-molten-potassium-salts", 20, "fluid", 2)
      },
      results =
      {
        PM.product("pm-hot-light-coolant", "fluid"):amount(15):catalyst(15):index(1):done(),
        PM.product("pm-graphene"):amount(3, 4):done()
      }
    },
    {
        type = "recipe",
        name = "pm-polonium-mixed-oxide-fuel",
        enabled = false,
        energy_required = 30,
        categories = {"crafting-with-fluid", "pm-industrial-nuclear-reactoring"},
        ingredients =
        {
            PM.ingredient("pm-polonium-210", 8),
            PM.ingredient("uranium-238", 12),
            PM.ingredient("pm-plutonium-239", 12),
            PM.ingredient("pm-advanced-processing-unit", 5),
            PM.ingredient("pm-boron", 25, "fluid"),
            PM.ingredient("pm-radiation-resistant-panelling", 18),
            PM.ingredient("pm-zircon", 10)
        },
        results = 
        {
            PM.product("pm-mixed-oxide-fuel"):amount(2):done()
        }
    },
    {
        type = "recipe",
        name = "pm-thorium-mixed-oxide-fuel",
        enabled = false,
        energy_required = 30,
        categories = {"crafting-with-fluid", "pm-industrial-nuclear-reactoring"},
        ingredients =
        {
            PM.ingredient("pm-liquid-thorium-fluoride", 4, "fluid"),
            PM.ingredient("uranium-238", 12),
            PM.ingredient("pm-plutonium-239", 12),
            PM.ingredient("pm-advanced-processing-unit", 5),
            PM.ingredient("pm-boron", 25, "fluid"),
            PM.ingredient("pm-radiation-resistant-panelling", 18),
            PM.ingredient("pm-zircon", 10)
        },
        results = 
        {
            PM.product("pm-mixed-oxide-fuel"):amount(2):done()
        }
    },
    {
        type = "recipe",
        name = "pm-strontium-mixed-oxide-fuel",
        enabled = false,
        energy_required = 30,
        categories = {"crafting-with-fluid", "pm-industrial-nuclear-reactoring"},
        ingredients =
        {
            PM.ingredient("pm-strontium-ore", 8),
            PM.ingredient("uranium-238", 12),
            PM.ingredient("pm-plutonium-239", 12),
            PM.ingredient("pm-advanced-processing-unit", 5),
            PM.ingredient("pm-boron", 25, "fluid"),
            PM.ingredient("pm-radiation-resistant-panelling", 18),
            PM.ingredient("pm-zircon", 10)
        },
        results = 
        {
            PM.product("pm-mixed-oxide-fuel"):amount(2):done()
        }
    },
    --[[{
        type = "recipe",
        name = "pm-gamma-beacon-fuel-canister",
        enabled = false,
        energy_required = 60,
        ingredients = 
        {
            PM.ingredient("pm-cobalt-60", 3),
            PM.ingredient("pm-")
        }
    }--]]
  {
    type = "recipe",
    name = "pm-hypercoolant-space-hardened-shielding",
      icons = 
      {
        {
          icon = "__periodic-madness__/graphics/icons/space-hardened-shielding.png",
          icon_size = 64,
        },
        {
          icon = "__periodic-madness__/graphics/icons/fluids/hypercoolant.png",
          icon_size = 64,
          shift = {8, -8},
          scale = 0.33
        },
      },
    enabled = false,
    energy_required = 8,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-silicon-on-sapphire", 4),
        PM.ingredient("pm-silicon-carbide", 3),
        PM.ingredient("pm-radiation-resistant-panelling", 8),
        PM.ingredient("pm-hypercoolant", 7.5, "fluid"),
    },
    results =
    {
        PM.product("pm-space-hardened-shielding"):amount(3):done()
    }
  },
} --[[@as data.RecipePrototype[] ]])