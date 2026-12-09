--im going insane

data:extend({

  {
    type = "recipe",
    name = "pm-molten-cadmium-telluride",
    enabled = false,
    energy_required = 9,
    categories = {"pm-moltening"},
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-cadnium-plate", 6),
      PM.ingredient("pm-tellurium-plate", 6)
    },
    results = 
    {
      PM.product("pm-molten-cadmium-telluride", "fluid"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cadmium-telluride",
    enabled = false,
    energy_required = 9,
    categories = {"pm-coldening"},
    allow_productivity = true,
    main_product = "pm-cadmium-telluride",
    ingredients = 
    {
      PM.ingredient("pm-molten-cadmium-telluride", 1, "fluid"),
    },
    results = 
    {
      PM.product("pm-cadmium-telluride"):amount(1):done(),
      PM.product("pm-cadmium-telluride"):amount(1):chance(0.5):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-molten-uhrlumin-precursor-alloy",
    enabled = false,
    energy_required = 18,
    categories = {"pm-moltening"},
    subgroup = "pm-uhrlumin",
    order = "a",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-aluminium-plate", 7),
      PM.ingredient("pm-molten-copper", 5, "fluid"),
      PM.ingredient("pm-magnesium-plate", 2)
    },
    results =
    {
      PM.product("pm-molten-uhrlumin-precursor-alloy", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-inert-molten-uhrlumin-precursor-alloy",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-uhrlumin-precursor-alloy.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/industrial-noble-gas.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 18,
    categories = {"pm-moltening"}, --should be in one of the new furnaces
    subgroup = "pm-uhrlumin",
    order = "aa",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-aluminium-plate", 12),
      PM.ingredient("pm-molten-copper", 7.5, "fluid"),
      PM.ingredient("pm-magnesium-plate", 3),
      PM.ingredient("pm-industrial-noble-gas", 15, "fluid")
    },
    results =
    {
      PM.product("pm-molten-uhrlumin-precursor-alloy", "fluid"):amount(10):done(),
      PM.product("pm-industrial-noble-gas", "fluid"):amount(7.5):catalyst(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-uhrlumin-precursor-billet",
    enabled = false,
    energy_required = 13.5,
    categories = {"pm-coldening"},
    subgroup = "pm-uhrlumin",
    order = "b",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-molten-uhrlumin-precursor-alloy", 5, "fluid")
    },
    results = 
    {
      PM.product("pm-uhrlumin-precursor-billet"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-uhrlumin",
    enabled = false,
    energy_required = 9,
    categories = {"pm-moltening"},
    subgroup = "pm-uhrlumin",
    order = "c",
    main_product = "pm-molten-uhrlumin",
    ingredients =
    {
      PM.ingredient("pm-uhrlumin-precursor-billet", 5),
      PM.ingredient("pm-zinc-plate", 5),
      PM.ingredient("pm-molten-manganese", 2.5, "fluid"),
      PM.ingredient("pm-filled-flux-container", 2)
    },
    results = 
    {
      PM.product("pm-molten-uhrlumin", "fluid"):amount(10):done(),
      PM.product("pm-flux-container"):amount(2):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-uhrlumin-plate",
    enabled = false,
    energy_required = 4.5,
    categories = {"pm-coldening"},
    subgroup = "pm-uhrlumin",
    order = "d",
    main_product = "pm-uhrlumin-plate",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-molten-uhrlumin", 10, "fluid"),
      PM.ingredient("pm-crucible", 2)
    },
    results = 
    {
      PM.product("pm-uhrlumin-plate"):amount(5):done(),
      PM.product("pm-crucible"):amount(2):chance(0.75):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-inconel-625-precursor-alloy",
    enabled = false,
    energy_required = 18,
    categories = {"pm-moltening"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-nickel-plate", 7),
      PM.ingredient("pm-molten-cobalt", 5, "fluid"),
      PM.ingredient("pm-molybdenum-ore", 3)
    },
    results = 
    {
      PM.product("pm-inconel-625-precursor-alloy", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-inert-inconel-625-precursor-alloy",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-inconel-625-precursor-alloy.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/industrial-noble-gas.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 18,
    categories = {"pm-moltening"},
    subgroup = "pm-inconel-625",
    order = "aa",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-nickel-plate", 12),
      PM.ingredient("pm-molten-cobalt", 7.5, "fluid"),
      PM.ingredient("pm-industrial-noble-gas", 15, "fluid"),
      PM.ingredient("pm-molybdenum-ore", 5)
    },
    results = 
    {
      PM.product("pm-inconel-625-precursor-alloy", "fluid"):amount(10):done(),
      PM.product("pm-industrial-noble-gas", "fluid"):amount(7.5):catalyst(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-inconel-625-precursor-billet",
    enabled = false,
    energy_required = 13.5,
    categories = {"pm-coldening"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-inconel-625-precursor-alloy", 5, "fluid")
    },
    results = 
    {
      PM.product("pm-inconel-625-precursor-billet"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-inconel-625",
    enabled = false,
    energy_required = 9,
    categories = {"pm-moltening"},
    main_product = "pm-molten-inconel-625",
    ingredients =
    {
      PM.ingredient("pm-inconel-625-precursor-billet", 5),
      PM.ingredient("pm-chromium-ore", 5),
      PM.ingredient("pm-molten-manganese", 2.5, "fluid"),
      PM.ingredient("pm-filled-flux-container", 2)
    },
    results =
    {
      PM.product("pm-molten-inconel-625", "fluid"):amount(10):done(),
      PM.product("pm-flux-container"):amount(2):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-inconel-625-plate",
    enabled = false,
    energy_required = 4.5,
    categories = {"pm-coldening"},
    main_product = "pm-inconel-625-plate",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-molten-inconel-625", 10, "fluid"),
      PM.ingredient("pm-crucible", 2)
    },
    results = 
    {
      PM.product("pm-inconel-625-plate"):amount(5):done(),
      PM.product("pm-crucible"):amount(2):chance(0.75):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sterling-silver-precursor-alloy",
    enabled = false,
    energy_required = 18,
    categories = {"pm-moltening"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-silver-plate", 8),
      PM.ingredient("pm-molten-copper", 3, "fluid"),
      PM.ingredient("pm-germanium-ore", 3)
    },
    results = 
    {
      PM.product("pm-sterling-silver-precursor-alloy", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sterling-silver-precursor-billet",
    enabled = false,
    energy_required = 13.5,
    categories = {"pm-coldening"},
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-sterling-silver-precursor-alloy", 5, "fluid")
    },
    results = 
    {
      PM.product("pm-sterling-silver-precursor-billet"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-sterling-silver",
    enabled = false,
    energy_required = 9,
    categories = {"pm-moltening"},
    main_product = "pm-molten-sterling-silver",
    ingredients =
    {
      PM.ingredient("pm-sterling-silver-precursor-billet", 5),
      PM.ingredient("pm-industrial-grade-silicon-ore", 3),
      PM.ingredient("pm-molten-platinum", 2, "fluid"),
      PM.ingredient("pm-boron", 2, "fluid"),
      PM.ingredient("pm-filled-flux-container", 2)
    },
    results =
    {
      PM.product("pm-molten-sterling-silver", "fluid"):amount(10):done(),
      PM.product("pm-flux-container"):amount(2):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-sterling-silver-plate",
    enabled = false,
    energy_required = 9,
    categories = {"crafting-with-fluid"},
    main_product = "pm-sterling-silver-plate",
    allow_productivity = true,
    ingredients =
    {
      PM.ingredient("pm-molten-sterling-silver", 10, "fluid"),
      PM.ingredient("pm-industrial-noble-gas", 15, "fluid"),
      PM.ingredient("pm-crucible", 2)
    },
    results = 
    {
      PM.product("pm-sterling-silver-plate"):amount(5):done(),
      PM.product("pm-crucible"):amount(2):chance(0.75):catalyst(2):done(),
      PM.product("pm-industrial-noble-gas", "fluid"):amount(7.5):catalyst(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-C103-precursor",
    enabled = false,
    energy_required = 9,
    categories = {"pm-moltening"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-titanium-plate", 4),
        PM.ingredient("steam", 50, "fluid"),
        PM.ingredient("pm-yttrium-ore", 2),
        PM.ingredient("pm-zinc-plate", 4)
    },
    results =
    {
        PM.product("pm-molten-C103-precursor", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-niobium-molten-C103",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-C103.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/niobium-plate.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.23
      },
    },
    enabled = false,
    energy_required = 18,
    categories = {"pm-moltening"},
    subgroup = "pm-c103",
    order = "ba",
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-niobium-plate", 9),
        PM.ingredient("pm-molten-C103-precursor", 10, "fluid"),
        PM.ingredient("pm-industrial-noble-gas", 20, "fluid"),
        PM.ingredient("pm-hafnium-ore", 6),
        PM.ingredient("pm-zirconia", 3)
    },
    results =
    {
        PM.product("pm-molten-C103", "fluid"):amount(20):done(),
        PM.ingredient("pm-industrial-noble-gas", 10, "fluid"),
    }
  },
  {
    type = "recipe",
    name = "pm-tantalum-molten-C103",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-C103.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/tantalum-plate.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.23
      },
    },
    enabled = false,
    energy_required = 18,
    categories = {"pm-moltening"},
    subgroup = "pm-c103",
    order = "bb",
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-tantalum-plate", 9),
        PM.ingredient("pm-molten-C103-precursor", 10, "fluid"),
        PM.ingredient("pm-industrial-noble-gas", 20, "fluid"),
        PM.ingredient("pm-hafnium-ore", 6),
        PM.ingredient("pm-zirconia", 3)
    },
    results =
    {
        PM.product("pm-molten-C103", "fluid"):amount(20):done(),
        PM.ingredient("pm-industrial-noble-gas", 10, "fluid"),
    }
  },
  {
    type = "recipe",
    name = "pm-C103-plate",
    enabled = false,
    energy_required = 36,
    categories = {"pm-coldening"},
    allow_productivity = true,
    main_product = "pm-C103-plate",
    ingredients =
    {
        PM.ingredient("pm-molten-C103", 10, "fluid"),
        PM.ingredient("pm-crucible", 2)
    },
    results = 
    {
      PM.product("pm-C103-plate"):amount(5):done(),
      PM.product("pm-crucible"):amount(2):chance(0.75):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-yellow-high-density-structure-alloy",
    crafting_machine_tint = 
    {
        primary = {0.49, 0.42, 0.122}
    },
    enabled = false,
    energy_required = 36,
    categories = {"pm-blast-smelting"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-osmiridium-plate", 6),
        PM.ingredient("pm-molten-platinum", 10, "fluid"),
        PM.ingredient("pm-molten-steel", 2.5, "fluid"),
        PM.ingredient("pm-gold-plate", 8),
        PM.ingredient("pm-carbon", 24)
    },
    results =
    {
        PM.product("pm-molten-yellow-high-density-structure-alloy", "fluid"):amount(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-blue-high-density-structure-alloy",
    crafting_machine_tint =
    {
        primary = {0.122, 0.412, 0.49}
    },
    enabled = false,
    energy_required = 36,
    categories = {"pm-blast-smelting"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-rhenium-plate", 6),
        PM.ingredient("pm-molten-tungsten", 10, "fluid"),
        PM.ingredient("pm-molten-steel", 2.5, "fluid"),
        PM.ingredient("pm-rhodium-plate", 8),
        PM.ingredient("pm-chromium-ore", 12)
    },
    results =
    {
        PM.product("pm-molten-blue-high-density-structure-alloy", "fluid"):amount(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-high-density-structure-mixture",
    enabled = false,
    energy_required = 48,
    categories = {"pm-moltening"},
    main_product = "pm-molten-high-density-structure-mixture",
    ingredients =
    {
        PM.ingredient("pm-molten-yellow-high-density-structure-alloy", 10, "fluid"),
        PM.ingredient("pm-molten-blue-high-density-structure-alloy", 10, "fluid"),
        PM.ingredient("pm-filled-flux-container", 2),
    },
    results =
    {
        PM.product("pm-molten-high-density-structure-mixture", "fluid"):amount(20):done(),
        PM.product("pm-flux-container"):amount(2):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-ReBCO-precursor-alloy",
    enabled = false,
    energy_required = 30,
    categories = {"pm-moltening"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-ReBCO-mixture", 15),
        PM.ingredient("pm-molten-copper", 7.5, "fluid"),
        PM.ingredient("pm-samarium", 3)
    },
    results = 
    {
        PM.product("pm-molten-ReBCO-precursor-alloy", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ReBCO-precursor-billet",
    enabled = false,
    energy_required = 30,
    categories = {"pm-coldening"},
    ingredients =
    {
        PM.ingredient("pm-molten-ReBCO-precursor-alloy", 10, "fluid"),
        PM.ingredient("pm-neodymium-plate", 3)
    },
    results =
    {
        PM.product("pm-ReBCO-precursor-billet"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-ReBCO",
    enabled = false,
    energy_required = 45,
    categories = {"pm-moltening"},
    main_product = "pm-molten-ReBCO",
    ingredients = 
    {
        PM.ingredient("pm-ReBCO-precursor-billet", 5),
        PM.ingredient("pm-filled-flux-container", 3),
        PM.ingredient("pm-gadolinium", 3),
        PM.ingredient("pm-europium", 3)
    },
    results = 
    {
        PM.product("pm-molten-ReBCO", "fluid"):amount(10):done(),
        PM.product("pm-flux-container"):amount(3):catalyst(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ReBCO",
    enabled = false,
    energy_required = 45,
    categories = {"pm-coldening"},
    allow_productivity = true,
    main_product = "pm-ReBCO",
    ingredients = 
    {
        PM.ingredient("pm-molten-ReBCO", 5, "fluid"),
        PM.ingredient("pm-crucible", 2)
    },
    results = 
    {
        PM.product("pm-ReBCO"):amount(2):done(),
        PM.product("pm-crucible"):amount(2):chance(0.75):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-red-low-density-structure-alloy",
    crafting_machine_tint = 
    {
        primary = {0.49, 0.42, 0.122}
    },
    enabled = false,
    energy_required = 36,
    categories = {"pm-blast-smelting"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-zirconia", 6),
        PM.ingredient("pm-molten-titanium", 5, "fluid"),
        PM.ingredient("pm-molten-aluminium", 7.5, "fluid"),
        PM.ingredient("pm-scandium-oxide", 8),
        PM.ingredient("copper-plate", 24)
    },
    results =
    {
        PM.product("pm-molten-red-low-density-structure-alloy", "fluid"):amount(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-green-low-density-structure-alloy",
    crafting_machine_tint =
    {
        primary = {0.122, 0.412, 0.49}
    },
    enabled = false,
    energy_required = 36,
    categories = {"pm-blast-smelting"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-erbium-plate", 4),
        PM.ingredient("pm-molten-tin", 5, "fluid"),
        PM.ingredient("pm-molten-aluminium", 7.5, "fluid"),
        PM.ingredient("pm-lithium-ore", 8),
        PM.ingredient("pm-vanadium-oxide", 12)
    },
    results =
    {
        PM.product("pm-molten-green-low-density-structure-alloy", "fluid"):amount(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-low-density-structure-mixture",
    enabled = false,
    energy_required = 48,
    categories = {"pm-moltening"},
    main_product = "pm-molten-low-density-structure-mixture",
    ingredients =
    {
        PM.ingredient("pm-molten-red-low-density-structure-alloy", 10, "fluid"),
        PM.ingredient("pm-molten-green-low-density-structure-alloy", 10, "fluid"),
        PM.ingredient("pm-filled-flux-container", 3),
    },
    results =
    {
        PM.product("pm-molten-low-density-structure-mixture", "fluid"):amount(20):done(),
        PM.product("pm-flux-container"):amount(3):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-cyan-heullserloch-alloy",
    crafting_machine_tint = 
    {
        primary = {0.49, 0.42, 0.122}
    },
    enabled = false,
    energy_required = 45,
    categories = {"pm-blast-smelting"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-neodymium-plate", 8),
        PM.ingredient("pm-molten-iron", 20, "fluid"),
        PM.ingredient("pm-molten-aluminium", 10, "fluid"),
        PM.ingredient("pm-lutetium", 3),
        PM.ingredient("pm-praseodymium", 6),
        PM.ingredient("pm-scandium-oxide", 24)
    },
    results =
    {
        PM.product("pm-molten-cyan-heullserloch-alloy", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-yellow-heullserloch-alloy",
    crafting_machine_tint = 
    {
        primary = {0.49, 0.42, 0.122}
    },
    enabled = false,
    energy_required = 45,
    categories = {"pm-blast-smelting"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-ytterbium-plate", 8),
        PM.ingredient("pm-molten-cadnium", 20, "fluid"),
        PM.ingredient("pm-molten-aluminium", 10, "fluid"),
        PM.ingredient("pm-strontium-ore", 3),
        PM.ingredient("pm-gadolinium", 6),
        PM.ingredient("pm-carbon", 24)
    },
    results =
    {
        PM.product("pm-molten-yellow-heullserloch-alloy", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-magenta-heullserloch-alloy",
    crafting_machine_tint = 
    {
        primary = {0.49, 0.42, 0.122}
    },
    enabled = false,
    energy_required = 45,
    categories = {"pm-blast-smelting"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-dysprosium-plate", 8),
        PM.ingredient("pm-molten-cobalt", 20, "fluid"),
        PM.ingredient("pm-molten-aluminium", 10, "fluid"),
        PM.ingredient("pm-zirconia", 6),
        PM.ingredient("pm-samarium", 6),
        PM.ingredient("pm-magnesium-chloride", 12)
    },
    results =
    {
        PM.product("pm-molten-magenta-heullserloch-alloy", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-black-heullserloch-alloy",
    crafting_machine_tint = 
    {
        primary = {0.49, 0.42, 0.122}
    },
    enabled = false,
    energy_required = 45,
    categories = {"pm-blast-smelting"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-holmium-plate", 8),
        PM.ingredient("pm-molten-nickel", 20, "fluid"),
        PM.ingredient("pm-molten-aluminium", 10, "fluid"),
        PM.ingredient("pm-barium-ore", 6),
        PM.ingredient("pm-terbium", 6),
        PM.ingredient("pm-vanadium-oxide", 24)
    },
    results =
    {
        PM.product("pm-molten-black-heullserloch-alloy", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-bright-heullserloch-mixture",
    enabled = false,
    energy_required = 60,
    categories = {"pm-moltening"},
    main_product = "pm-molten-bright-heullserloch-mixture",
    ingredients =
    {
        PM.ingredient("pm-filled-flux-container", 3),
        PM.ingredient("pm-molten-cyan-heullserloch-alloy", 5, "fluid"),
        PM.ingredient("pm-molten-yellow-heullserloch-alloy", 5, "fluid"),
    },
    results =
    {
        PM.product("pm-molten-bright-heullserloch-mixture", "fluid"):amount(10):done(),
        PM.product("pm-flux-container"):amount(3):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-dark-heullserloch-mixture",
    enabled = false,
    energy_required = 60,
    categories = {"pm-moltening"},
    main_product = "pm-molten-dark-heullserloch-mixture",
    ingredients =
    {
        PM.ingredient("pm-filled-flux-container", 3),
        PM.ingredient("pm-molten-magenta-heullserloch-alloy", 5, "fluid"),
        PM.ingredient("pm-molten-black-heullserloch-alloy", 5, "fluid"),
    },
    results =
    {
        PM.product("pm-molten-dark-heullserloch-mixture", "fluid"):amount(10):done(),
        PM.product("pm-flux-container"):amount(3):chance(0.66):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-heullserloch-alloy-precursor",
    enabled = false,
    energy_required = 20,
    categories = {"pm-reverberatory-smelting"},
    main_product = "pm-molten-heullserloch-alloy-precursor",
    ingredients = 
    {
        PM.ingredient("pm-molten-bright-heullserloch-mixture", 7.5, "fluid"),
        PM.ingredient("pm-molten-dark-heullserloch-mixture", 7.5, "fluid"),
    },
    results = 
    {
        PM.product("pm-molten-heullserloch-alloy-precursor", "fluid"):amount(12.5):done(),
        PM.product("pm-heullserloch-alloy-precursor-scrap"):amount(1, 4):chance(0.85):done()
    }
  },
  {
    type = "recipe",
    name = "pm-cooled-heullserloch-magnet-block",
    enabled = false,
    energy_required = 27,
    categories = {"pm-coldening"},
    main_product = "pm-cooled-heullserloch-magnet-block",
    ingredients =
    {
        PM.ingredient("pm-crucible", 4),
        PM.ingredient("pm-molten-heullserloch-alloy-precursor", 10, "fluid")
    },
    results =
    {
        PM.product("pm-cooled-heullserloch-magnet-block"):amount(2):done(),
    }
  },

  {
    type = "recipe",
    name = "pm-molten-potassium-salts",
    enabled = false,
    energy_required = 2.5,
    categories = {"pm-moltening"},
    subgroup = "pm-glassing",
    order = "aa",
    ingredients =
    {
      PM.ingredient("pm-molten-zinc", 5, "fluid"),
      PM.ingredient("pm-potassium", 5),
      PM.ingredient("pm-sodium", 10)
    },
    results =
    {
      PM.product("pm-molten-potassium-salts", "fluid"):amount(12):done()
    }
  },
  {
    type = "recipe",
    name = "pm-potassium-salt-glass",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/glass-pane.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-potassium-salts.png",
        icon_size = 64,
      },
    },
    enabled = false,
    energy_required = 3,
    categories = {"pm-coldening"},
    subgroup = "pm-glassing",
    order = "ba",
    ingredients =
    {
      PM.ingredient("pm-molten-potassium-salts", 2, "fluid"),
      PM.ingredient("pm-sand", 8)
    },
    results =
    {
      PM.product("pm-glass-pane"):amount(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-borosilicate-glass",
    icon_size = 64,
        icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-borosilicate-glass.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    enabled = false,
    energy_required = 9,
    categories = {"pm-moltening"},
    subgroup = "pm-borosilicate-glassing",
    order = "a",
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 5),
      PM.ingredient("pm-boric-oxide", 6),
      PM.ingredient("pm-aluminium-plate", 4),
      PM.ingredient("pm-industrial-grade-silicon-ore", 3),
      PM.ingredient("pm-molten-tin", 2, "fluid")
    },
    results =
    {
      PM.product("pm-molten-borosilicate-glass", "fluid"):amount(7.5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-glass-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/borosillicate-glass-cooling.png",
    enabled = false,
    energy_required = 9,
    categories = {"pm-coldening"},
    subgroup = "pm-borosilicate-glassing",
    order = "b",
    ingredients =
    {
      PM.ingredient("pm-molten-borosilicate-glass", 5, "fluid"),
      PM.ingredient("pm-crucible", 2)
    },
    results =
    {
      PM.product("pm-borosilicate-glass"):amount(5):done(),
      PM.product("pm-crucible"):amount(1, 2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-borosilicate-glass-fibers",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/glass-fibers.png",
        icon_size = 64
      },
      {
        icon = "__periodic-madness__/graphics/icons/borosilicate-glass-pane.png",
        icon_size = 64
      },
    },
    enabled = false,
    energy_required = 1,
    categories = {"pm-moltening"},
    subgroup = "pm-borosilicate-glassing",
    order = "d",
    ingredients =
    {
      PM.ingredient("pm-molten-borosilicate-glass", 2.5, "fluid"),
      PM.ingredient("pm-filled-flux-container", 1)
    },
    results =
    {
      PM.product("pm-glass-fibers"):amount(15):done(),
      PM.product("pm-flux-container"):amount(1):chance(0.9):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-titanium-sapphire",
    enabled = false,
    energy_required = 10,
    categories = {"pm-moltening"},
    subgroup = "pm-sapphire-ptm",
    order = "d",
    ingredients = 
    {
      PM.ingredient("pm-molten-titanium", 5, "fluid"),
      PM.ingredient("pm-cut-sapphire", 2)
    },
    results =
    {
      PM.product("pm-titanium-sapphire"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-strontium-glass",
    enabled = false,
    energy_required = 9,
    categories = {"pm-moltening"},

    ingredients =
    {
      PM.ingredient("pm-molten-glass", 10, "fluid"),
      PM.ingredient("pm-strontium-ore", 4),
      PM.ingredient("pm-barium-ore", 2)
    },
    results =
    {
      PM.product("pm-molten-strontium-glass", "fluid"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-strontium-glass",
    enabled = false,
    energy_required = 9,
    categories = {"pm-coldening"},
    ingredients =
    {
      PM.ingredient("pm-molten-strontium-glass", 5, "fluid"),
    },
    results =
    {
      PM.product("pm-strontium-glass"):amount(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-erbium-doped-fiberglass",
    enabled = false,
    energy_required = 9,
    categories = {"pm-moltening"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-glass-fibers", 30),
        PM.ingredient("pm-erbium-plate", 5),
        PM.ingredient("pm-red-phosphorus", 15),
        PM.ingredient("pm-yttrium-ore", 8),
        PM.ingredient("pm-molten-aluminium", 7.5, "fluid")
    },
    results =
    {
        PM.product("pm-erbium-doped-fiberglass"):amount(20):done()
    }
  },
  {
    type = "recipe",
    name = "pm-solid-mercury",
    enabled = false,
    energy_required = 3,
    categories = {"pm-coldening"},
    ingredients = 
    {
      PM.ingredient("pm-liquid-mercury", 10, "fluid")
    },
    results = 
    {
      PM.product("pm-solid-mercury"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-mercury-melting",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/solid-mercury-melting.png",
    enabled = false,
    energy_required = 3,
    categories = {"pm-moltening"},
    ingredients =
    {
      PM.ingredient("pm-solid-mercury", 1)
    },
    results = 
    {
      PM.product("pm-liquid-mercury", "fluid"):amount(10):done()
    }
  },

  {
    type = "recipe",
    name = "pm-copper-wire-casting",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-copper.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__base__/graphics/icons/copper-cable.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-coldening"},
    subgroup = "pm-wires",
    order = "ab",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-molten-copper", 2.5, "fluid"),
      PM.ingredient("pm-germanium-ore", 3),
      PM.ingredient("pm-borax", 2)
    },
    results =
    {
      PM.product("copper-cable"):amount(15):done()
    }
  },
  {
    type = "recipe",
    name = "pm-gold-wire-casting",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-gold.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__periodic-madness__/graphics/icons/gold-wire.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-coldening"},
    subgroup = "pm-wires",
    order = "bb",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-molten-gold", 2.5, "fluid"),
      PM.ingredient("pm-palladium-plate", 2),
      PM.ingredient("pm-cobalt-plate", 3),
      PM.ingredient("pm-borax", 2)
    },
    results =
    {
      PM.product("pm-gold-wire"):amount(15):done()
    }
  },
  {
    type = "recipe",
    name = "pm-indium-wire-casting",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-indium.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__periodic-madness__/graphics/icons/indium-wire.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-coldening"},
    subgroup = "pm-wires",
    order = "db",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-molten-indium", 2.5, "fluid"),
      PM.ingredient("pm-thallium-plate", 3),
      PM.ingredient("pm-borax", 2)
    },
    results =
    {
      PM.product("pm-indium-wire"):amount(15):done()
    }
  },
  {
    type = "recipe",
    name = "pm-iron-gear-casting",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-iron.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__base__/graphics/icons/iron-gear-wheel.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-coldening"},
    subgroup = "pm-gears",
    order = "ab",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-molten-iron", 2.5, "fluid"),
      PM.ingredient("pm-industrial-grade-silicon-ore", 3),
      PM.ingredient("pm-coke", 2),
      PM.ingredient("pm-borax", 2)
    },
    results =
    {
      PM.product("iron-gear-wheel"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-brass-gear-casting",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-brass.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__periodic-madness__/graphics/icons/brass-gear.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    enabled = false,
    energy_required = 6,
    categories = {"pm-coldening"},
    subgroup = "pm-gears",
    order = "bb",
    allow_productivity = true,
    ingredients = 
    {
      PM.ingredient("pm-molten-brass", 2.5, "fluid"),
      PM.ingredient("pm-industrial-grade-silicon-ore", 3),
      PM.ingredient("pm-antimony-ore", 3),
      PM.ingredient("pm-borax", 2)
    },
    results =
    {
      PM.product("pm-brass-cog"):amount(5):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-glass",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-glass.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__periodic-madness__/graphics/icons/glass-pane.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    subgroup = "pm-glassing",
    order = "h",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    main_product = "pm-molten-glass",
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 10),
      PM.ingredient("steam", 50, "fluid")
    },
    results =
    {
      PM.product("pm-molten-glass", "fluid"):amount(3, 5):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-tinned-glass-melting",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-tin.png",
        icon_size = 64,
        shift = { 0, 1.5 }
      },
      {
        icon = "__periodic-madness__/graphics/icons/glass-pane.png",
        icon_size = 64,
        scale = 0.33,
        shift = {0, -7.5}
      },
    },
    subgroup = "pm-glassing",
    order = "ha",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-glass-pane", 10),
      PM.ingredient("pm-molten-tin", 10, "fluid")
    },
    results =
    {
      PM.product("pm-molten-glass", "fluid"):amount(5):done(),     --im sweating tf out URGHHH literally
      --the amount o time i spent staring at my code in disgust is TOO damn long
      -- fr!! comments, who needs those? i just Dont Stop.
      --tbf when i worked on my first game in unity the ariable for ground detection was called "GroundDontHurtMeNoMo"
      --least its memorable
      PM.product("pm-tin-plate"):amount(20):done()
    }
  },

  --MARK: Cold-inator
  {
    type = "recipe",
    name = "pm-glass-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/glass-cooling.png",
    categories = {"pm-coldening"},
    subgroup = "pm-glassing",
    order = "i",
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-molten-glass", 5, "fluid"),
      PM.ingredient("pm-crucible", 1),
    },
    results =
    {
      PM.product("pm-glass-pane"):amount(10):done(),
      PM.product("pm-crucible"):amount(1):chance(0.8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-silver-droplets",
    enabled = false,
    categories = {"pm-coldening"},
    energy_required = 9,
    ingredients =
    {
        PM.ingredient("pm-molten-silver", 10, "fluid")
    },
    results =
    {
        PM.product("pm-silver-droplets"):amount(50):done()
    }
  },

  --MARK: Alloy recipes

  {
    type = "recipe",
    name = "pm-molten-solder",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-solder.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/solder-plate.png",
        icon_size = 64,
        scale = 0.33,
      },
    },
    subgroup = "pm-alloys",
    order = "g",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    main_product = "pm-molten-solder",
    ingredients =
    {
      PM.ingredient("pm-tin-plate", 10),
      PM.ingredient("copper-plate", 10),
      PM.ingredient("pm-molten-iron", 2.5, "fluid"),
      PM.ingredient("pm-ammonium-chloride", 3)
    },
    results =
    {
      PM.product("pm-molten-solder", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-advanced-liquid-solder",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-solder.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/ores/barium-ore-icon.png",
        icon_size = 64,
        scale = 0.33,
        shift = { 0, -6 }
      },
    },
    subgroup = "pm-alloys",
    order = "g",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-red-phosphorus", 6),
      PM.ingredient("pm-barium-ore", 2),
      PM.ingredient("pm-tin-plate", 12),
      PM.ingredient("copper-plate", 12),
      PM.ingredient("pm-molten-zinc", 2.5, "fluid"),
      PM.ingredient("pm-ammonium-chloride", 4)
    },
    results =
    {
      PM.product("pm-molten-solder", "fluid"):amount(20):done()
    }
  },
  {
    type = "recipe",
    name = "pm-lead-liquid-solder",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/lead-solder-melting.png",
    subgroup = "pm-alloys",
    order = "ga",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    emissions_multiplier = 2.5,
    ingredients =
    {
      PM.ingredient("pm-tin-plate", 6),
      PM.ingredient("pm-lead-plate", 4),
      PM.ingredient("pm-nickel-plate", 4),
      PM.ingredient("pm-molten-iron", 1, "fluid"),
    },
    results =
    {
      PM.product("pm-molten-solder", "fluid"):amount(10):done(),
      PM.product("pm-polonium-210"):amount(0, 2):chance(0.25):done()
    }
  },
  {
    type = "recipe",
    name = "pm-bismuth-liquid-solder",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/bismuth-solder-melting.png",
    subgroup = "pm-alloys",
    order = "gb",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    ingredients =
    {
      PM.ingredient("pm-tin-plate", 6),
      PM.ingredient("pm-bismuth-ore", 4),
      PM.ingredient("pm-filled-flux-container", 2),
      PM.ingredient("pm-molten-iron", 5, "fluid")
    },
    results =
    {
      PM.product("pm-molten-solder", "fluid"):amount(10):done(),
      PM.product("pm-used-flux-container"):amount(2):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-solder-plate-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/solder-cooling.png",
    categories = {"pm-coldening"},
    subgroup = "pm-alloys",
    order = "h",
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    main_product = "pm-solder-plate",
    ingredients =
    {
      PM.ingredient("pm-molten-solder", 5, "fluid"),
      PM.ingredient("pm-crucible", 1),
    },
    results =
    {
      PM.product("pm-solder-plate"):amount(10):done(),
      PM.product("pm-crucible"):amount(1):chance(0.8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-steel",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-steel.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/steel-plate.png",
        icon_size = 64,
        scale = 0.33,
      },
    },
    subgroup = "pm-alloys",
    order = "ba",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    main_product = "pm-molten-steel",
    ingredients =
    {
      PM.ingredient("iron-plate", 8),
      PM.ingredient("pm-manganese-plate", 8),
      PM.ingredient("pm-vanadium-oxide", 4),
      PM.ingredient("pm-filled-flux-container", 1)
    },
    results =
    {
      PM.product("pm-molten-steel", "fluid"):amount(10):done(),
      PM.product("pm-flux-container"):amount(1):catalyst(1):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-steel-plate-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/steel-cooling.png",
    categories = {"pm-coldening"},
    subgroup = "pm-alloys",
    order = "bb",
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-molten-steel", 5, "fluid"),
      PM.ingredient("pm-crucible", 1),
    },
    results =
    {
      PM.product("steel-plate"):amount(10):done(),
      PM.product("pm-crucible"):amount(1):chance(0.8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-brass",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-brass.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/brass-plate.png",
        icon_size = 64,
        scale = 0.33,
      },
    },
    subgroup = "pm-alloys",
    order = "cb",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    main_product = "pm-molten-brass",
    ingredients =
    {
      PM.ingredient("copper-plate", 8),
      PM.ingredient("pm-zinc-plate", 8),
      PM.ingredient("pm-lead-plate", 2),
      PM.ingredient("pm-arsenic-ore", 2),
      PM.ingredient("pm-filled-flux-container", 1)
    },
    results =
    {
      PM.product("pm-molten-brass", "fluid"):amount(10):done(),
      PM.product("pm-flux-container"):amount(1):catalyst(1):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-brass-plate-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/brass-cooling.png",
    categories = {"pm-coldening"},
    subgroup = "pm-alloys",
    order = "cc",
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-molten-brass", 5, "fluid"),
      PM.ingredient("pm-crucible", 1),
    },
    results =
    {
      PM.product("pm-brass-plate"):amount(10):done(),
      PM.product("pm-crucible"):amount(1):chance(0.8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-stainless-steel",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-stainless-steel.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/stainless-steel-plate.png",
        icon_size = 64,
        scale = 0.33,
      },
    },
    subgroup = "pm-alloys",
    order = "ea",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    main_product = "pm-molten-stainless-steel",
    ingredients =
    {
      PM.ingredient("steel-plate", 8),
      PM.ingredient("pm-manganese-plate", 6),
      PM.ingredient("pm-chromium-ore", 4),
      PM.ingredient("pm-molybdenum-ore", 4),
      PM.ingredient("pm-filled-flux-container", 1)
    },
    results =
    {
      PM.product("pm-molten-stainless-steel", "fluid"):amount(10):done(),
      PM.product("pm-flux-container"):amount(1):catalyst(1):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-stainless-steel-plate-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/stainless-steel-cooling.png",
    categories = {"pm-coldening"},
    subgroup = "pm-alloys",
    order = "eb",
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-molten-stainless-steel", 5, "fluid"),
      PM.ingredient("pm-crucible", 1),
    },
    results =
    {
      PM.product("pm-stainless-steel-alloy"):amount(10):done(),
      PM.product("pm-crucible"):amount(1):chance(0.8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-molten-kasethal",
    icon_size = 64,
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/fluids/molten-kasethal.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/plates/kasethal-plate.png",
        icon_size = 64,
        scale = 0.33,
      },
    },
    subgroup = "pm-alloys",
    order = "fa",
    categories = {"pm-moltening"},
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    main_product = "pm-molten-kasethal",
    ingredients =
    {
      PM.ingredient("iron-plate", 15),
      PM.ingredient("pm-aluminium-plate", 10),
      PM.ingredient("pm-chromium-ore", 12),
      PM.ingredient("pm-filled-flux-container", 1)
    },
    results =
    {
      PM.product("pm-molten-kasethal", "fluid"):amount(10):done(),
      PM.product("pm-flux-container"):amount(1):catalyst(1):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-kasethal-plate-cooling",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/recipes/kasethal-cooling.png",
    categories = {"pm-coldening"},
    subgroup = "pm-alloys",
    order = "fb",
    energy_required = 9,
    enabled = false,
    allow_decomposition = false,
    ingredients =
    {
      PM.ingredient("pm-molten-kasethal", 5, "fluid"),
      PM.ingredient("pm-crucible", 1),
    },
    results =
    {
      PM.product("pm-kasethal-plate"):amount(10):done(),
      PM.product("pm-crucible"):amount(1):chance(0.8):done()
    }
  },
} --[[@as data.RecipePrototype[] ]])
