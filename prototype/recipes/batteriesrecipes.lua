--for all recipes related to batteries

data:extend({

  {
    type = "recipe",
    name = "pm-voltatic-pile",
    energy_required = 4,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-copper-anode", 6),
      PM.ingredient("pm-zinc-cathode", 6),
    },
    results = {
      PM.product("pm-uncharged-voltatic-pile"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-voltatic-pile-charging",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/charged-voltatic-pile.png",
    subgroup = "pm-batteries",
    order = "g",
    categories = {"pm-voltatic-charging"},
    enabled = false,
    energy_required = 1,
    ingredients =
    {
      PM.ingredient("pm-uncharged-voltatic-pile", 1)
    },
    results =
    {
      PM.product("pm-charged-voltatic-pile"):amount(1):chance(0.66):done(),
      PM.product("pm-broken-voltatic-pile"):amount(1):chance(0.33):done()
    }
  },
  {
    type = "recipe",
    name = "pm-voltatic-pile-fixing",
    subgroup = "pm-batteries",
    order = "h",
    enabled = false,
    energy_required = 2,
    ingredients =
    {
      PM.ingredient("pm-broken-voltatic-pile", 1),
      PM.ingredient("pm-copper-anode", 3),
      PM.ingredient("pm-zinc-cathode", 3),
    },
    results = {
      PM.product("pm-uncharged-voltatic-pile"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-copper-anode",
    enabled = false,
    energy_required = 6.4,
    categories = {"smelting"},
    ingredients =
    {
      PM.ingredient("copper-plate", 2)
    },
    results =
    {
      PM.product("pm-copper-anode"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-zinc-cathode",
    enabled = false,
    energy_required = 6.4,
    categories = {"smelting"},
    ingredients =
    {
      PM.ingredient("pm-zinc-plate", 2)
    },
    results =
    {
      PM.product("pm-zinc-cathode"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vanadium-oxide",
    enabled = false,
    energy_required = 2,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-vanadium-ore", 4),
      PM.ingredient("pm-oxygen-gas", 10, "fluid")
    },
    results =
    {
      PM.product("pm-vanadium-oxide"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vanadium-oxide-positive-solution",
    enabled = false,
    energy_required = 2,
    categories = {"chemistry"},
    ingredients =
    {
      PM.ingredient("pm-vanadium-oxide", 2),
      PM.ingredient("water", 50, "fluid")
    },
    results =
    {
      PM.product("pm-vanadium-oxide-positive-solution", "fluid"):amount(60):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vanadium-oxide-negative-solution",
    enabled = false,
    energy_required = 2,
    categories = {"chemistry"},
    ingredients =
    {
      PM.ingredient("pm-vanadium-oxide", 2),
      PM.ingredient("pm-acidic-water", 50, "fluid")
    },
    results =
    {
      PM.product("pm-vanadium-oxide-negative-solution", "fluid"):amount(60):done()
    }
  },
  {
    type = "recipe",
    name = "pm-battery-casing",
    enabled = false,
    energy_required = 2,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-aluminium-plate", 2),
      PM.ingredient("pm-nickel-plate", 2),
      PM.ingredient("pm-polyethylene-plastic", 4)
    },
    results =
    {
      PM.product("pm-battery-casing"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vanadium-redox-battery",
    categories = {"chemistry"},
    energy_required = 6,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-battery-casing", 1),
      PM.ingredient("pm-vanadium-oxide-negative-solution", 20, "fluid"),
      PM.ingredient("pm-vanadium-oxide-positive-solution", 20, "fluid"),
      PM.ingredient("pm-copper-anode", 2),
      PM.ingredient("pm-zinc-cathode", 2)
    },
    results =
    {
      PM.product("pm-vanadium-redox-battery"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ethylene-carbonate",
    enabled = false,
    energy_required = 4,
    categories = {"chemistry"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-carbon-dioxide-gas", 10, "fluid"),
      PM.ingredient("pm-ethylene-gas", 10, "fluid"),
    },
    results =
    {
      PM.product("pm-ethylene-carbonate", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lithium-ion-battery",
    categories = {"chemistry"},
    energy_required = 6,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-battery-casing", 1),
      PM.ingredient("pm-ethylene-carbonate", 20, "fluid"),
      PM.ingredient("pm-cobalt-plate", 4),
      PM.ingredient("pm-lithium-ore", 6)
    },
    results =
    {
      PM.product("pm-lithium-ion-battery"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lithium-sulfur-battery",
    categories = {"chemistry"},
    energy_required = 6,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-battery-casing", 2),
      PM.ingredient("pm-ethylene-carbonate", 20, "fluid"),
      PM.ingredient("sulfur", 6),
      PM.ingredient("pm-lithium-ore", 8)
    },
    results =
    {
      PM.product("pm-lithium-sulfur-battery"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lead-fluoride",
    enabled = false,
    energy_required = 3,
    categories = {"pm-acids"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-lead-plate", 8),
      PM.ingredient("pm-hydroflouric-acid", 18, "fluid")
    },
    results =
    {
      PM.product("pm-lead-fluoride"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-selenium-sulfur-battery",
    categories = {"chemistry"},
    energy_required = 6,
    enabled = false,
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-battery-casing", 1),
      PM.ingredient("pm-lead-fluoride", 4),
      PM.ingredient("pm-selenium-plate", 6),
      PM.ingredient("sulfur", 8),
      PM.ingredient("pm-lithium-ore", 6)
    },
    results =
    {
      PM.product("pm-selenium-sulfur-battery"):amount(1):done()
    }
  },

  {
    type = "recipe",
    name = "pm-charged-vanadium-redox-battery",
    categories = {"pm-battery-charging"},
    energy_required = 5,
    enabled = false,
    main_product = "pm-charged-vanadium-redox-battery",
    ingredients =
    {
      PM.ingredient("pm-vanadium-redox-battery", 1)
    },
    results =
    {
      PM.product("pm-charged-vanadium-redox-battery"):amount(1):chance(0.8):done(),
      PM.product("pm-broken-vanadium-redox-battery"):amount(1):chance(0.2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-charged-lithium-sulfur-battery",
    categories = {"pm-battery-charging"},
    energy_required = 2.5,
    enabled = false,
    main_product = "pm-charged-lithium-sulfur-battery",
    ingredients =
    {
      PM.ingredient("pm-lithium-sulfur-battery", 1)
    },
    results =
    {
      PM.product("pm-charged-lithium-sulfur-battery"):amount(1):chance(0.9):done(),
      PM.product("pm-broken-lithium-sulfur-battery"):amount(1):chance(0.1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-vanadium-redox-battery-fixing",
    categories = {"crafting-with-fluid"},
    energy_required = 5,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-broken-vanadium-redox-battery", 2),
      PM.ingredient("pm-zinc-cathode", 3),
      PM.ingredient("pm-vanadium-oxide-negative-solution", 20, "fluid")
    },
    results = 
    {
      PM.product("pm-vanadium-redox-battery"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lithium-sulfur-battery-fixing",
    categories = {"crafting-with-fluid"},
    energy_required = 5,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-broken-lithium-sulfur-battery", 2),
      PM.ingredient("pm-lithium-ore", 6),
      PM.ingredient("pm-ethylene-carbonate", 20, "fluid")
    },
    results = 
    {
      PM.product("pm-lithium-sulfur-battery"):amount(2):done()
    }
  },
} --[[@as data.RecipePrototype[] ]])

data.raw["recipe"]["battery"].subgroup = "pm-batteries"
data.raw["recipe"]["battery"].order = "m"
