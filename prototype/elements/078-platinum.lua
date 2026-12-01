data:extend({

  {
    type = "item",
    name = "pm-platinum-powder",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/platinum-powder.png",
    pictures = 
    {
      {filename = "__periodic-madness__/graphics/icons/ores/platinum-powder.png", size = 64, scale = 0.5 },
      {filename = "__periodic-madness__/graphics/icons/ores/platinum-powder-2.png", size = 64, scale = 0.45 },
    },
    subgroup = "pm-platinum-tm",
    order = "a",
    stack_size = 400
  },
  {
    type = "item",
    name = "pm-ammonium-chloride",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ammonium-chloride.png",
    pictures = 
    {
      {filename = "__periodic-madness__/graphics/icons/ammonium-chloride.png", size = 64, scale = 0.5 },
      {filename = "__periodic-madness__/graphics/icons/ammonium-chloride-2.png", size = 64, scale = 0.46 },
    },
    subgroup = "pm-platinum-tm",
    order = "x",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-platinum-ore",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/ores/platinum-ore-icon.png",
    pictures =
    {
      {filename = "__periodic-madness__/graphics/icons/ores/platinum-ore-icon.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/platinum-ore-icon-2.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/platinum-ore-icon-3.png", size = 64, scale = 0.5},
      {filename = "__periodic-madness__/graphics/icons/ores/platinum-ore-icon-4.png", size = 64, scale = 0.5},
    },
    subgroup = "pm-platinum-tm",
    order = "b",
    stack_size = 200
  },

  {
    type = "fluid",
    name = "pm-nickel-froth",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/nickel-froth.png",
    subgroup = "pm-cadmium-tm",
    order = "a",
    default_temperature = 15,
    base_color = {r = 0.32, g = 0.49, b = 0.87},
    flow_color = {r = 0.32, g = 0.49, b = 0.87},
    auto_barrel = false
  },

  {
    type = "recipe",
    name = "pm-nickel-chunk-frothing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/nickel-chunk-frothing.png",
    categories = {"pm-washing"},
    subgroup = "pm-platinum-tm",
    order = "a",
    enabled = false,
    energy_required = 2,
    crafting_machine_tint =
    {
        primary = {r = 0.62, g = 0.79, b = 0.9, a = 0.8}
    },
    ingredients =
    {
      PM.ingredient("pm-nickel-powder", 12),
      PM.ingredient("water", 25, "fluid"),
      PM.ingredient("pm-acidic-water", 50, "fluid")
    },
    results =
    {
      PM.product("pm-nickel-froth", "fluid"):amount(5):done(),
      PM.product("pm-nickel-tailings", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-platinum-nickel-froth-seperation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/platinum-nickel-froth-seperation.png",
    categories = {"pm-moltening"},
    subgroup = "pm-platinum-tm",
    order = "b",
    enabled = false,
    energy_required = 8,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-nickel-froth", 10, "fluid"),
      PM.ingredient("pm-sand", 5),
      PM.ingredient("pm-coke", 3)
    },
    results =
    {
      PM.product("pm-nickel-chunk"):amount(2, 4):done(),
      PM.product("pm-platinum-powder"):amount(8):done(),
      PM.product("pm-ferrum"):amount(2, 5):chance(0.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-platinum-powder-seperation",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/recipes/platinum-powder-seperation.png",
    categories = {"pm-acids"},
    subgroup = "pm-platinum-tm",
    order = "d",
    enabled = false,
    energy_required = 6,
    ingredients =
    {
      PM.ingredient("pm-platinum-powder", 4),
      PM.ingredient("pm-hydrochloric-acid", 20, "fluid")
    },
    results =
    {
      PM.product("pm-platinum-ore"):amount(1, 3):done(),
      PM.product("pm-ammonium-chloride"):amount(1, 2):chance(0.6):done()
    }
  },
  {
    type = "recipe",
    name = "pm-nickel-tailings-looping",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/nickel-tailings-looping.png",
    crafting_machine_tint = 
    {
        primary = {0.584, 0.769, 0.753}
    },
    categories = {"pm-mixing"},
    subgroup = "pm-platinum-tm",
    order = "c",
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-nickel-tailings", 10, "fluid"),
      PM.ingredient("pm-acidic-water", 25, "fluid")
    },
    results =
    {
      PM.product("pm-nickel-tailings", "fluid"):amount(2, 8):done(),
      PM.product("pm-nickel-froth", "fluid"):amount(5):chance(0.9):done()
    }
  },

  {
    type = "recipe",
    name = "pm-fluxed-platinum-nickel-froth-seperation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/flux-platinum-nickel-froth-seperation.png",
    categories = {"pm-moltening"},
    subgroup = "pm-platinum-tm",
    order = "ba",
    enabled = false,
    energy_required = 8,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-nickel-froth", 5, "fluid"),
      PM.ingredient("pm-filled-flux-container", 1)
    },
    results =
    {
      PM.product("pm-nickel-chunk"):amount(0, 2):done(),
      PM.product("pm-platinum-powder"):amount(8):done(),
      PM.product("pm-used-flux-container"):amount(1):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-platinum-plate",
    subgroup = "pm-platinum-tm",
    order = "e",
    categories = {"smelting"},
    energy_required = 3.2,
    enabled = false,
    allow_productivity = true,
    ingredients = { PM.ingredient("pm-platinum-ore", 1) },
    results = {
      PM.product("pm-platinum-plate"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-platinum",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-platinum.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/platinum-plate.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    subgroup = "pm-platinum-tm",
    order = "f",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-platinum-plate", 10),
      PM.ingredient("steam", 50, "fluid")
    },
    results =
    {
      PM.product("pm-molten-platinum", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-platinum-plate-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/platinum-cooling.png",
    categories = {"pm-coldening"},
    subgroup = "pm-platinum-tm",
    order = "g",
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-molten-platinum", 5, "fluid"),
      PM.ingredient("pm-crucible", 1),
    },
    results =
    {
      PM.product("pm-platinum-plate"):amount(10):done(),
      PM.product("pm-crucible"):amount(1):chance(0.8):done()
    }
  },
})
