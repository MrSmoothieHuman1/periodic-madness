data:extend({

  {
    type = "item",
    name = "pm-cobalt-blue",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/cobalt-blue.png",
    subgroup = "pm-cobalt-tm",
    order = "a",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-cobaltite",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/cobaltite.png",
    pictures =
    {
      { filename = "__periodic-madness__/graphics/icons/ores/cobaltite.png",   size = 64, scale = 0.5 },
      { filename = "__periodic-madness__/graphics/icons/ores/cobaltite-2.png", size = 64, scale = 0.5 },
      { filename = "__periodic-madness__/graphics/icons/ores/cobaltite-3.png", size = 64, scale = 0.5 },
    },
    subgroup = "pm-cobalt-tm",
    order = "b",
    stack_size = 400
  },
  {
    type = "item",
    name = "pm-cobalt-ore",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/cobalt-ore-icon.png",
    pictures =
    {
      {filename = "__periodic-madness__/graphics/icons/ores/cobalt-ore-icon.png", size = 64, scale = 0.5 },
      {filename = "__periodic-madness__/graphics/icons/ores/cobalt-ore-icon-2.png", size = 64, scale = 0.5 },
      {filename = "__periodic-madness__/graphics/icons/ores/cobalt-ore-icon-3.png", size = 64, scale = 0.5 },
      {filename = "__periodic-madness__/graphics/icons/ores/cobalt-ore-icon-4.png", size = 64, scale = 0.5 },
    },
    subgroup = "pm-cobalt-tm",
    order = "c",
    stack_size = 200
  },
  {
    type = "item",
    name = "pm-cobalt-magneto-orbital-trap",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/mixed-astatine-MOT.png",
    pictures =
    {
      {
        layers =
        {
          {
            filename = "__periodic-madness__/graphics/icons/mixed-astatine-MOT.png",
            size = 64,
            scale = 0.5,
          },
          {
            filename = "__periodic-madness__/graphics/light/filled-MOT-light.png",
            flags = { "light" },
            draw_as_light = true,
            size = 64,
            scale = 0.5,
          },
        }
      },
      {
        layers =
        {
          {
            filename = "__periodic-madness__/graphics/icons/mixed-astatine-MOT-2.png",
            size = 64,
            scale = 0.5,
          },
          {
            filename = "__periodic-madness__/graphics/light/filled-MOT-2-light.png",
            flags = { "light" },
            draw_as_light = true,
            size = 64,
            scale = 0.5,
          },
        }
      },
    },
    subgroup = "pm-cobalt-tm",
    order = "x",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-cobalt-60-magneto-orbital-trap",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/mixed-astatine-MOT.png",
    pictures =
    {
      {
        layers =
        {
          {
            filename = "__periodic-madness__/graphics/icons/mixed-astatine-MOT.png",
            size = 64,
            scale = 0.5,
          },
          {
            filename = "__periodic-madness__/graphics/light/filled-MOT-light.png",
            flags = { "light" },
            draw_as_light = true,
            size = 64,
            scale = 0.5,
          },
        }
      },
      {
        layers =
        {
          {
            filename = "__periodic-madness__/graphics/icons/mixed-astatine-MOT-2.png",
            size = 64,
            scale = 0.5,
          },
          {
            filename = "__periodic-madness__/graphics/light/filled-MOT-2-light.png",
            flags = { "light" },
            draw_as_light = true,
            size = 64,
            scale = 0.5,
          },
        }
      },
    },
    subgroup = "pm-cobalt-tm",
    order = "xa",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-cobalt-60-container",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/cobalt-blue.png",
    subgroup = "pm-cobalt-tm",
    order = "xb",
    stack_size = 10
  },
  {
    type = "item",
    name = "pm-cobalt-60",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/cobalt-blue.png",
    subgroup = "pm-cobalt-tm",
    order = "xc",
    stack_size = 5
  },

  {
    type = "recipe",
    name = "pm-copper-chunk-frothing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/copper-chunk-frothing.png",
    categories = {"pm-washing"},
    subgroup = "pm-cobalt-tm",
    order = "a",
    enabled = false,
    energy_required = 2,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-copper-chunk", 8),
      PM.ingredient("water", 25, "fluid"),
      PM.ingredient("pm-acidic-water", 10, "fluid")
    },
    results =
    {
      PM.product("pm-copper-froth", "fluid"):amount(5):done(),
      PM.product("pm-copper-tailings", "fluid"):amount(10):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-copper-froth-seperation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/copper-froth-seperation.png",
    categories = {"pm-moltening"},
    subgroup = "pm-cobalt-tm",
    order = "b",
    enabled = false,
    energy_required = 12,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-copper-froth", 10, "fluid"),
      PM.ingredient("pm-sand", 5),
      PM.ingredient("pm-coke", 3)
    },
    results =
    {
      PM.product("pm-copper-chunk"):amount(2):done(),
      PM.product("pm-cobaltite"):amount(0, 2):chance(0.69):done(),
      PM.product("pm-cobalt-blue"):amount(4):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-cobalt-blue-seperation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/cobalt-blue-seperation.png",
    categories = {"pm-crushing"},
    subgroup = "pm-cobalt-tm",
    order = "c",
    enabled = false,
    energy_required = 3,
    ingredients =
    {
      PM.ingredient("pm-cobalt-blue", 4)
    },
    results =
    {
      PM.product("pm-cobalt-ore"):amount(2):done(),
      PM.product("pm-aluminium-ore"):amount(0, 2):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-copper-tailings-looping",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/copper-tailings-looping.png",
    crafting_machine_tint = 
    {
        primary = {0.91, 0.62, 0.322}
    },
    categories = {"pm-mixing"},
    subgroup = "pm-cobalt-tm",
    order = "ca",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-copper-tailings", 10, "fluid"),
      PM.ingredient("pm-acidic-water", 5, "fluid")
    },
    results =
    {
      PM.product("pm-copper-tailings", "fluid"):amount(2, 8):done(),
      PM.product("pm-copper-froth", "fluid"):amount(5):chance(0.7):done()
    }
  } --[[@as data.RecipePrototype]],

  {
    type = "recipe",
    name = "pm-fluxed-copper-froth-seperation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/fluxed-copper-froth-seperation.png",
    categories = {"pm-moltening"},
    subgroup = "pm-cobalt-tm",
    order = "ba",
    enabled = false,
    energy_required = 12,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-copper-froth", 5, "fluid"),
      PM.ingredient("pm-filled-flux-container", 1)
    },
    results =
    {
      PM.product("pm-copper-chunk"):amount(1):done(),
      PM.product("pm-cobaltite"):amount(1):chance(0.34):done(),
      PM.product("pm-cobalt-blue"):amount(4):done(),
      PM.product("pm-used-flux-container"):amount(1):catalyst(1):done(),
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-cobalt-blue",
    energy_required = 3,
    categories = {"pm-moltening"},
    subgroup = "pm-cobalt-tm",
    order = "ca",
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-cobalt-plate", 6),
      PM.ingredient("pm-aluminium-plate", 12),
      PM.ingredient("pm-oxygen-gas", 24, "fluid")
    },
    results =
    {
      PM.product("pm-cobalt-blue"):amount(6):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-cobalt-plate",
    subgroup = "pm-cobalt-tm",
    order = "d",
    categories = {"smelting"},
    energy_required = 3.2,
    enabled = false,
    allow_productivity = true,
    ingredients = { PM.ingredient("pm-cobalt-ore", 1) },
    results = {
      PM.product("pm-cobalt-plate"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-cobalt",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-cobalt.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/cobalt-plate.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    subgroup = "pm-cobalt-tm",
    order = "e",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-cobalt-plate", 10),
      PM.ingredient("steam", 50, "fluid")
    },
    results =
    {
      PM.product("pm-molten-cobalt", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cobalt-plate-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/cobalt-cooling.png",
    categories = {"pm-coldening"},
    subgroup = "pm-cobalt-tm",
    order = "f",
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-molten-cobalt", 5, "fluid"),
      PM.ingredient("pm-crucible", 1),
    },
    results =
    {
      PM.product("pm-cobalt-plate"):amount(10):done(),
      PM.product("pm-crucible"):amount(1):chance(0.8):done()
    }
  },

  {
    type = "recipe",
    name = "pm-cobalt-magneto-orbital-trap",
    enabled = false,
    energy_required = 10,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-magneto-orbital-trap", 2),
        PM.ingredient("pm-cobalt-plate", 100),
        PM.ingredient("pm-industrial-noble-gas", 25, "fluid")
    },
    results =
    {
        PM.product("pm-cobalt-magneto-orbital-trap"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cobalt-isotope-centrifuging",
    enabled = false,
    energy_required = 5,
    categories = {"centrifuging"},
    main_product = "pm-cobalt-magneto-orbital-trap",
    ingredients =
    {
        PM.ingredient("pm-cobalt-magneto-orbital-trap", 1)
    },
    results =
    {
        PM.product("pm-cobalt-magneto-orbital-trap"):amount(1):chance(0, 0.5):catalyst(1):done(),
        PM.product("pm-cobalt-60-magneto-orbital-trap"):amount(1):chance(0.5, 1):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cobalt-60-container",
    enabled = false,
    energy_required = 20,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-lead-plate", 12),
        PM.ingredient("pm-polyethylene-plastic", 8),
        PM.ingredient("low-density-structure", 1),
        PM.ingredient("pm-stainless-steel-alloy", 6)
    },
    results =
    {
        PM.product("pm-cobalt-60-container"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cobalt-60",
    enabled = false,
    energy_required = 10,
    main_product = "pm-cobalt-60",
    categories = {"pm-industrial-nuclear-reactoring"},
    ingredients = 
    {
        PM.ingredient("pm-cobalt-60-magneto-orbital-trap", 1),
        PM.ingredient("pm-cobalt-60-container", 3)
    },
    results =
    {
        PM.product("pm-cobalt-60"):amount(3):done(),
        PM.product("pm-magneto-orbital-trap"):amount(1):catalyst(1):done()    
    }
  }
  
})
