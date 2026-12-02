local item_sounds = require("__base__.prototypes.item_sounds")
data:extend({
  {
    type = "item",
    name = "pm-lithium-chloride",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/lithium-chloride.png",
    pictures =
    {
      { filename = "__periodic-madness__/graphics/icons/ores/lithium-chloride.png",   size = 64, scale = 0.5 },
      { filename = "__periodic-madness__/graphics/icons/ores/lithium-chloride-2.png", size = 64, scale = 0.5 },
    },
    subgroup = "pm-lithium-am",
    order = "f",
    stack_size = 200
  },
  {
    type = "item",
    name = "pm-lithium-bromide",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/lithium-bromide.png",
    pictures =
    {
      { filename = "__periodic-madness__/graphics/icons/ores/lithium-bromide.png",   size = 64, scale = 0.5 },
      { filename = "__periodic-madness__/graphics/icons/ores/lithium-bromide-2.png", size = 64, scale = 0.5 },
    },
    subgroup = "pm-lithium-am",
    order = "i",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-lithium-ore",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/lithium-ore-icon.png",
    pictures =
    {
      {filename = "__periodic-madness__/graphics/icons/ores/lithium-ore-icon.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/lithium-ore-icon-2.png", size = 64, scale = 0.5},
    },
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
    subgroup = "pm-lithium-am",
    order = "g",
    protons = 3,
    neutrons = 4,
    stack_size = 200
  },

  {
    type = "fluid",
    name = "pm-brine",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/brine.png",
    subgroup = "pm-lithium-am",
    order = "a",
    default_temperature = 15,
    base_color = {r = 0.16, g = 0.89, b = 0.79},
    flow_color = {r = 0.16, g = 0.69, b = 0.79},
  },
  {
    type = "fluid",
    name = "pm-low-brine",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/low-brine.png",
    subgroup = "pm-lithium-am",
    order = "c",
    default_temperature = 15,
    base_color = {r = 0.16, g = 0.99, b = 0.89},
    flow_color = {r = 0.16, g = 0.99, b = 0.89},
    auto_barrel = false,
  },
  {
    type = "fluid",
    name = "pm-medium-brine",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/med-brine.png",
    subgroup = "pm-lithium-am",
    order = "d",
    default_temperature = 15,
    base_color = {r = 0.16, g = 0.99, b = 0.99},
    flow_color = {r = 0.16, g = 0.99, b = 0.99},
    auto_barrel = false,
  },
  {
    type = "fluid",
    name = "pm-high-brine",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/high-brine.png",
    subgroup = "pm-lithium-am",
    order = "e",
    default_temperature = 15,
    base_color = {r = 0.26, g = 0.99, b = 0.99},
    flow_color = {r = 0.26, g = 0.99, b = 0.99},
    auto_barrel = false,
  },
  {
    type = "fluid",
    name = "pm-lithium-hydroxide",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/lithium-hydroxide.png",
    subgroup = "pm-lithium-am",
    order = "h",
    default_temperature = 15,
    base_color = {r = 0.863, g = 0.842, b = 1 },
    flow_color = {r = 0.863, g = 0.842, b = 1 },
  },

  {
    type = "recipe",
    name = "pm-calcium-brine",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/calcium-brine.png",
    energy_required = 3,
    categories = {"pm-washing"},
    subgroup = "pm-lithium-am",
    order = "a",
    enabled = false,
    crafting_recipe_tint = 
    {
        primary = {r = 0.16, g = 0.89, b = 0.79}
    },
    ingredients =
    {
      PM.ingredient("pm-seawater", 20, "fluid"),
      PM.ingredient("pm-calcium-chloride", 5),
      PM.ingredient("pm-sea-salt", 5)
    },
    results =
    {
      PM.product("pm-brine", "fluid"):amount(25):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-sodium-brine",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/sodium-brine.png",
    energy_required = 4,
    categories = {"pm-washing"},
    subgroup = "pm-lithium-am",
    order = "b",
    enabled = false,
    crafting_recipe_tint = 
    {
        primary = {r = 0.26, g = 0.91, b = 0.83}
    },
    ingredients =
    {
      PM.ingredient("pm-seawater", 20, "fluid"),
      PM.ingredient("pm-sea-salt", 15)
    },
    results =
    {
      PM.product("pm-brine", "fluid"):amount(25):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-low-brine",
    categories = {"pm-leaching"},
    enabled = false,
    energy_required = 30,
    main_product = "pm-low-brine",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-brine", 150, "fluid")
    },
    results =
    {
      PM.product("pm-low-brine", "fluid"):amount(150):done(),
      PM.product("pm-lithium-chloride"):amount(2, 4):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-medium-brine",
    categories = {"pm-leaching"},
    enabled = false,
    energy_required = 30,
    main_product = "pm-medium-brine",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-low-brine", 150, "fluid")
    },
    results =
    {
      PM.product("pm-medium-brine", "fluid"):amount(150):done(),
      PM.product("pm-lithium-chloride"):amount(4, 8):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-high-brine",
    categories = {"pm-leaching"},
    enabled = false,
    energy_required = 30,
    main_product = "pm-high-brine",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-medium-brine", 150, "fluid")
    },
    results =
    {
      PM.product("pm-high-brine", "fluid"):amount(100):done(),
      PM.product("pm-lithium-chloride"):amount(8, 12):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-lithium-chloride",
    categories = {"pm-leaching"},
    enabled = false,
    energy_required = 15,
    main_product = "pm-lithium-chloride",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-high-brine", 100, "fluid")
    },
    results =
    {
      PM.product("pm-lithium-chloride"):amount(12):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-lithium-ore",
    categories = {"pm-electrolysis"},
    subgroup = "pm-lithium-am",
    order = "f",
    enabled = false,
    energy_required = 5,
    main_product = "pm-lithium-ore",
    ingredients =
    {
      PM.ingredient("pm-lithium-chloride", 5),
      PM.ingredient("steam", 10, "fluid")
    },
    results =
    {
      PM.product("pm-lithium-ore"):amount(5):done(),
      PM.product("pm-chlorine", "fluid"):amount(3, 5):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-lithium-hydroxide",
    categories = {"pm-electrolysis"},
    enabled = false,
    energy_required = 1,
    main_product = "pm-lithium-hydroxide",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-lithium-ore", 5),
      PM.ingredient("sulfur", 6),
      PM.ingredient("pm-calcite", 3)
    },
    results =
    {
      PM.product("pm-lithium-hydroxide", "fluid"):amount(10):done(),
      PM.product("pm-calcium-sulfate"):amount(1, 3):chance(0.5):done()
    }
  } --[[@as data.RecipePrototype]],
  {
    type = "recipe",
    name = "pm-lithium-bromide",
    crafting_machine_tint =
    {
        primary = {0.725, 0.925, 0.949},
        secondary = {0.82, 0.698, 0.529},
        tertiary = {0.82, 0.698, 0.529, 0.5},
        quartenary = {0.725, 0.925, 0.949}
    },
    categories = {"chemistry"},
    subgroup = "pm-lithium-am",
    order = "h",
    enabled = false,
    energy_required = 2,
    ingredients =
    {
      PM.ingredient("pm-lithium-hydroxide", 10, "fluid"),
      PM.ingredient("pm-bromine", 10, "fluid")
    },
    results =
    {
      PM.product("pm-lithium-bromide"):amount(5):done()
    }
  } --[[@as data.RecipePrototype]]
})
