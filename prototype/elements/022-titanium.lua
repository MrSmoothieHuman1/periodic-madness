--the recipe chain for Titanium

data:extend({
  {
    type = "item",
    name = "pm-titanium-oxide",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/titanium-oxide.png",
    pictures =
    {
      {filename = "__periodic-madness__/graphics/icons/ores/titanium-oxide.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/titanium-oxide-2.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/titanium-oxide-3.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/titanium-oxide-4.png", size = 64, scale = 0.5},
    },
    subgroup = "pm-titanium-tm",
    order = "b",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-titanium-chunks",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/titanium-chunks.png",
    pictures =
    {
      { filename = "__periodic-madness__/graphics/icons/ores/titanium-chunks.png",   size = 64, scale = 0.5 },
      { filename = "__periodic-madness__/graphics/icons/ores/titanium-chunks-2.png", size = 64, scale = 0.5 }
    },
    subgroup = "pm-titanium-tm",
    order = "a",
    stack_size = 150
  },
  {
    type = "item",
    name = "pm-titanium-ore",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/titanium-ore-icon.png",
    pictures =
    {
      {filename = "__periodic-madness__/graphics/icons/ores/titanium-ore-icon.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/titanium-ore-icon-2.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/titanium-ore-icon-3.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/titanium-ore-icon-4.png", size = 64, scale = 0.5},
    },
    subgroup = "pm-titanium-tm",
    order = "d",
    stack_size = 200
  },

  {
    type = "recipe",
    name = "pm-titanium-chunks",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/silver-chunks.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/hydrochloric-acid.png",
        icon_size = 64,
      },
    },
    categories = {"pm-acids"},
    subgroup = "pm-titanium-tm",
    order = "a",
    enabled = false,
    energy_required = 8,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-transition-metals-ore", 12),
      PM.ingredient("pm-hydrochloric-acid", 20, "fluid")
    },
    results =
    {
      PM.product("pm-titanium-chunks"):amount(8):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-titanium-oxide",
    categories = {"pm-acids"},
    subgroup = "pm-titanium-tm",
    order = "c",
    enabled = false,
    energy_required = 8,
    ingredients =
    {
      PM.ingredient("pm-titanium-chunks", 4),
      PM.ingredient("pm-coke", 3)
    },
    results =
    {
      PM.product("pm-titanium-oxide"):amount(6):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-fluxed-titanium-oxide",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/titanium-oxide.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/filled-flux-container.png",
        icon_size = 64
      }
    },
    categories = {"pm-acids"},
    subgroup = "pm-titanium-tm",
    order = "ca",
    enabled = false,
    energy_required = 4,
    ingredients =
    {
      PM.ingredient("pm-titanium-chunks", 4),
      PM.ingredient("pm-filled-flux-container", 1)
    },
    results =
    {
      PM.product("pm-titanium-oxide"):amount(6):done(),
      PM.product("pm-used-flux-container"):amount(1):catalyst(1):done(),
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-titanium-chloride",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/titanium-tetrachloride.png",
        icon_size = 64,
        scale = 0.4
      },
      {
        icon = "__periodic-madness__/graphics/icons/ores/titanium-ore-icon.png",
        icon_size = 64,
      },
  },
    subgroup = "pm-titanium-tm",
    order = "d",
    categories = {"pm-washing"},
    enabled = false,
    energy_required = 2,
    main_product = "pm-titanium-chloride",
    ingredients =
    {
      PM.ingredient("pm-titanium-oxide", 3),
      PM.ingredient("pm-chlorine", 10, "fluid")
    },
    results =
    {
      PM.product("pm-titanium-chloride", "fluid"):amount(2):done(),
      PM.product("pm-coke"):amount(0, 1):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-titanium-ore",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/recipes/titanium-chloride-seperation.png",
    subgroup = "pm-titanium-tm",
    order = "e",
    categories = {"pm-acids"},
    energy_required = 4,
    enabled = false,
    main_product = "pm-titanium-ore",
    ingredients =
    {
      PM.ingredient("pm-titanium-chloride", 2, "fluid")
    },
    results =
    {
      PM.product("pm-titanium-ore"):amount(4):done(),
      PM.product("pm-chlorine", "fluid"):amount(5):done(),
      PM.product("pm-ferrum"):amount(0, 3):done()
    }
  } --[[@as data.RecipePrototype]],
  --titanium plate is order f
  {
    type = "recipe",
    name = "pm-argon-titanium-melting",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/argon-titanium-welding.png",
    subgroup = "pm-titanium-tm",
    order = "i",
    categories = {"pm-moltening"},
    energy_required = 4.5,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-argon-gas", 40, "fluid"),
      PM.ingredient("pm-titanium-oxide", 15)
    },
    results =
    {
      PM.product("pm-molten-titanium", "fluid"):amount(5):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-chromic-titanium-leeching",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/ores/titanium-chunks.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/chromic-acid.png",
        icon_size = 64,
        scale = 0.45,
      },
    },
    categories = {"pm-acids"},
    subgroup = "pm-titanium-tm",
    order = "b",
    enabled = false,
    energy_required = 4,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-transition-metals-ore", 12),
      PM.ingredient("pm-chromic-acid", 10, "fluid")
    },
    results =
    {
      PM.product("pm-titanium-chunks"):amount(8):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-titanium-plate",
    subgroup = "pm-titanium-tm",
    order = "f",
    categories = {"smelting"},
    energy_required = 3.2,
    enabled = false,
    allow_productivity = true,
    ingredients = { PM.ingredient("pm-titanium-ore", 1) },
    results = {
      PM.product("pm-titanium-plate"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-titanium",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-titanium.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/titanium-plate.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    subgroup = "pm-titanium-tm",
    order = "g",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-titanium-plate", 10),
      PM.ingredient("steam", 50, "fluid")
    },
    results =
    {
      PM.product("pm-molten-titanium", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-titanium-plate-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/titanium-cooling.png",
    categories = {"pm-coldening"},
    subgroup = "pm-titanium-tm",
    order = "h",
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-molten-titanium", 5, "fluid"),
      PM.ingredient("pm-crucible", 1),
    },
    results =
    {
      PM.product("pm-titanium-plate"):amount(10):done(),
      PM.product("pm-crucible"):amount(1):chance(0.8):done()
    }
  },
})
