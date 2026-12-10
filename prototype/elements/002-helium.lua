data:extend({
  {
    type = "item",
    name = "pm-helium-air-filter",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/helium-air-filter.png",
    subgroup = "pm-helium-nb",
    order = "a",
    stack_size = 100
  },

  {
    type = "fluid",
    name = "pm-helium-gas",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/helium-gas.png",
    subgroup = "pm-helium-nb",
    order = "b",
    protons = 2,
    neutrons = 2,
    default_temperature = 15,
    gas_temperature = 15,
    base_color = {r = 0.7, g = 1, b = 0.7},
    flow_color = {r = 0.7, g = 1, b = 0.7},
  },
  {
    type = "fluid",
    name = "pm-helium-3",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/helium-gas.png",
    subgroup = "pm-helium-nb",
    order = "ba",
    default_temperature = 15,
    gas_temperature = 15,
    base_color = {r = 0.7, g = 1, b = 0.7},
    flow_color = {r = 0.7, g = 1, b = 0.7},
  },
  {
    type = "fluid",
    name = "pm-liquid-helium",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/liquid-helium.png",
    subgroup = "pm-helium-nb",
    order = "x",
    default_temperature = 15,
    base_color = {r = 0.7, g = 1, b = 0.7},
    flow_color = {r = 0.9, g = 1, b = 0.9},
  },

  {
    type = "recipe",
    name = "pm-helium-air-filter",
    enabled = false,
    energy_required = 4,
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-advanced-air-filter", 2),
        PM.ingredient("pm-sodium", 4),
        PM.ingredient("pm-iodine", 3),
        PM.ingredient("pm-lightweight-framing", 5)
    },
    results = 
    {
        PM.product("pm-helium-air-filter"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-helium-gas",
    enabled = false,
    energy_required = 2,
    categories = {"pm-atmospheric-condensing"},
    main_product = "pm-helium-gas",
    ingredients =
    {
        PM.ingredient("pm-helium-air-filter", 1),
        PM.ingredient("pm-mixed-noble-gas", 25, "fluid")
    },
    results = 
    {
        PM.product("pm-helium-gas", "fluid"):amount(17.5):done(),
        PM.product("pm-trace-gas", "fluid"):amount(15):chance(0.5):done(),
        PM.product("pm-helium-air-filter"):amount(1):chance(0.5):catalyst(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-helium-gas-into-industrial-noble-gas",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/industrial-noble-gas.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/helium-gas.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 4,
    categories = {"pm-atmospheric-condensing"},
    subgroup = "pm-helium-nb",
    order = "c",
    ingredients =
    {
        PM.ingredient("pm-helium-gas", 20, "fluid"),
        PM.ingredient("pm-vanadium-oxide-catalyst", 2)
    },
    results =
    {
        PM.product("pm-industrial-noble-gas", "fluid"):amount(5):done(),
        PM.product("pm-vanadium-oxide-catalyst"):amount(2):chance(0.34, 1):done(),
        PM.product("pm-catalyst-container"):amount(2):chance(0, 0.34):done()
    }
},
{
  type = "recipe",
  name = "pm-helium-gas-atmospheric-voiding",
  icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/helium-gas.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/nuh-uh-64.png",
        icon_size = 64,
        scale = 0.4
      },
    },
  categories = {"pm-atmospheric-condensing"},
  subgroup = "pm-helium-nb",
  order = "x",
  enabled = false,
  energy_required = 6,
  emissions_multiplier = 0.5,
  ingredients =
  {
    PM.ingredient("pm-helium-gas", 25, "fluid")
  },
  results = {}
},

{
    type = "recipe",
    name = "pm-helium-isotope-crystallisation",
    enabled = false,
    energy_required = 20,
    categories = {"pm-crystallisation"},
    allow_productivity = true,
    main_product = "pm-helium-3",
    ingredients = 
    {
        PM.ingredient("pm-helium-gas", 10, "fluid")
    },
    results =
    {
        PM.product("pm-helium-gas", "fluid"):amount(8.5):chance(0, 0.85):catalyst(8.5):done(),
        PM.product("pm-helium-3", "fluid"):amount(1, 1.5):chance(0.85, 1):done()
    }
},
{
  type = "recipe",
  name = "pm-liquid-helium",
  enabled = false,
  energy_required = 15,
  categories = {"pm-cryogenics"},
  allow_productivity = true,
  main_product = "pm-liquid-helium",
  ingredients =
  {
      PM.ingredient("pm-helium-3", 10, "fluid"),
      PM.ingredient("pm-cerium-plate", 4),
      PM.ingredient("pm-rhenium-platinum-catalyst", 6),
      PM.ingredient("pm-liquid-hydrogen", 2.5, "fluid"),
      PM.ingredient("pm-light-coolant", 5, "fluid")
  },
  results =
  {
      PM.product("pm-liquid-helium", "fluid"):amount(1):done(),
      PM.product("pm-hydrogen-gas", "fluid"):amount(20):catalyst(20):done(),
      PM.product("pm-hot-light-coolant", "fluid"):amount(5):catalyst(5):done(),
      PM.product("pm-rhenium-platinum-catalyst"):amount(6):done()
  }
},
})