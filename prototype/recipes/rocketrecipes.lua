data:extend({
--MARK: Rocket fuels
   {
    type = "recipe",
    name = "pm-ammonium-nitrate",
    enabled = false,
    energy_required = 5,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-ammonium-nitrate",
    ingredients = 
    {
        PM.ingredient("pm-ammonia-gas", 10, "fluid"),
        PM.ingredient("pm-nitric-acid", 10, "fluid"),
        PM.catalyst_ingredient("pm-yttrium-catalyst", 2, 2)
    },
    results =
    {
        PM.product("pm-ammonium-nitrate"):amount(10):done(),
        PM.product("pm-catalyst-container"):amount(2):chance(0, 0.2):catalyst(2):done(),
        PM.product("pm-yttrium-catalyst"):amount(2):chance(0.2, 1):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ammonium-dinitramide-solution",
    enabled = false,
    energy_required = 10,
    categories = {"chemistry"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-ammonium-nitrate", 5),
        PM.ingredient("pm-nitric-acid", 5, "fluid"),
        PM.ingredient("sulfuric-acid", 10, "fluid")
    },
    results =
    {
        PM.product("pm-ammonium-dinitramide-solution", "fluid"):amount(20):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ammonium-dinitramide-ampule",
    enabled = false,
    energy_required = 10,
    categories = {"pm-crystallisation"},
    allow_productivity = true,
    main_product = "pm-ammonium-dinitramide-ampule",
    ingredients =
    {
        PM.ingredient("pm-empty-glass-ampule", 8),
        PM.ingredient("pm-ammonium-dinitramide-solution", 20, "fluid", 2),
        PM.ingredient("pm-light-coolant", 10, "fluid", 1),
        PM.ingredient("pm-lithium-hydroxide", 25, "fluid", 3)
    },
    results =
    {
        PM.product("pm-hot-light-coolant", "fluid"):amount(10):catalyst(10):index(1):done(),
        PM.product("pm-ammonium-dinitramide-ampule"):amount(8):catalyst(8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-hypercoolant-ammonium-dinitramide-ampule",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/ammonium-dinitramide-ampule.png",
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
    categories = {"pm-crystallisation"},
    allow_productivity = true,
    main_product = "pm-ammonium-dinitramide-ampule",
    ingredients =
    {
        PM.ingredient("pm-empty-glass-ampule", 8),
        PM.ingredient("pm-ammonium-dinitramide-solution", 15, "fluid", 2),
        PM.ingredient("pm-hypercoolant", 7.5, "fluid", 1),
        PM.ingredient("pm-lithium-hydroxide", 25, "fluid", 3)
    },
    results =
    {
        PM.product("pm-hot-light-coolant", "fluid"):amount(10):catalyst(10):index(1):done(),
        PM.product("pm-ammonium-dinitramide-ampule"):amount(8):catalyst(8):done()
    }
  },
  {
    type = "recipe",
    name = "pm-hexamethyleneteramine",
    enabled = false,
    energy_required = 6,
    categories = {"pm-mixing"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-methanol", 12, "fluid"),
        PM.ingredient("pm-ammonia-gas", 8, "fluid")
    },
    results =
    {
        PM.product("pm-hexamethyleneteramine"):amount(4):done()
    }
  },
  {
    type = "recipe",
    name = "pm-HMX",
    enabled = false,
    energy_required = 12,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-HMX",
    ingredients =
    {
        PM.ingredient("pm-hexamethyleneteramine", 2),
        PM.ingredient("pm-acetic-acid", 8, "fluid"),
        PM.catalyst_ingredient("pm-palladium-catalyst", 3, 3)
    },
    results =
    {
        PM.product("pm-HMX"):amount(2):done(),
        PM.product("pm-palladium-catalyst"):amount(3):chance(0.25, 1):catalyst(3):done(),
        PM.product("pm-catalyst-container"):amount(3):chance(0, 0.25):catalyst(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-rocket-control-unit",
    enabled = false,
    energy_required = 35,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
      {
        PM.ingredient("pm-CRT", 1),
        PM.ingredient("pm-fluid-circuit", 3),
        PM.ingredient("processing-unit", 3),
        PM.ingredient("pm-heavy-lubricant", 8, "fluid"),
        PM.ingredient("pm-polyethylene-plastic", 6),
      },
    results = 
    {
      PM.product("pm-rocket-control-unit"):amount(1):done()
    }
  },

    {
    type = "recipe",
    name = "pm-nitrogen-dioxide",
    enabled = false,
    energy_required = 12,
    categories = {"chemistry"},
    allow_productivity = true,
    ingredients = 
    {
        PM.ingredient("pm-nitric-oxide", 10, "fluid"),
        PM.ingredient("steam", 25, "fluid")
    },
    results =
    {
        PM.product("pm-nitrogen-dioxide", "fluid"):amount(10):done()
    }
  },
  {
    type = "recipe",
    name = "pm-dinitrogen-tetroxide",
    enabled = false,
    energy_required = 6,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-dinitrogen-tetroxide",
    ingredients =
    {
        PM.ingredient("pm-nitrogen-dioxide", 10, "fluid"),
        PM.catalyst_ingredient("copper-plate", 4, 4)
    },
    results =
    {
        PM.product("pm-dinitrogen-tetroxide", "fluid"):amount(5):done(),
        PM.product("pm-nitric-acid", "fluid"):amount(5):chance(0.5):done(),
        PM.product("copper-plate"):amount(4):chance(0.85):done()
    }
  },

  {
    type = "recipe",
    name = "pm-high-sulfur-refined-kerosene",
    enabled = false,
    energy_required = 4,
    categories = {"oil-processing"},
    allow_productivity = true,
    main_product = "pm-high-sulfur-refined-kerosene",
    ingredients =
    {
        PM.ingredient("pm-kerosene", 100, "fluid"),
        PM.ingredient("steam", 50, "fluid")
    },
    results =
    {
        PM.product("pm-high-sulfur-refined-kerosene", "fluid"):amount(75):done(),
        PM.product("pm-oil-residuals", "fluid"):amount(10):chance(0.25):done(),
        PM.product("sulfur"):amount(2, 3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-medium-sulfur-refined-kerosene",
    enabled = false,
    energy_required = 6,
    categories = {"oil-processing"},
    allow_productivity = true,
    main_product = "pm-medium-sulfur-refined-kerosene",
    ingredients =
    {
        PM.ingredient("pm-high-sulfur-refined-kerosene", 75, "fluid"),
        PM.ingredient("steam", 33, "fluid"),
        PM.catalyst_ingredient("pm-vanadium-oxide-catalyst", 2, 2)
    },
    results = 
    {
        PM.product("pm-medium-sulfur-refined-kerosene", "fluid"):amount(50):done(),
        PM.product("pm-fuel-oils", "fluid"):amount(10):chance(0.15):done(),
        PM.product("sulfur"):amount(0, 1):done(),
        PM.product("pm-vanadium-oxide-catalyst"):amount(2):catalyst(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-low-sulfur-refined-kerosene",
    enabled = false,
    energy_required = 8,
    categories = {"oil-processing"},
    allow_productivity = true,
    main_product = "pm-low-sulfur-refined-kerosene",
    ingredients =
    {
        PM.ingredient("pm-medium-sulfur-refined-kerosene", 50, "fluid"),
        PM.ingredient("steam", 25, "fluid"),
        PM.catalyst_ingredient("pm-cobalt-catalyst", 3, 3)
    },
    results = 
    {
        PM.product("pm-low-sulfur-refined-kerosene", "fluid"):amount(25):done(),
        PM.product("pm-lubricating-oils", "fluid"):amount(10):chance(0.05):done(),
        PM.product("sulfur"):amount(1):chance(0.5):done(),
        PM.product("pm-cobalt-catalyst"):amount(3):catalyst(3):done()
    }
  },

  {
    type = "recipe",
    name = "pm-RP-1",
    enabled = false,
    energy_required = 12,
    categories = {"chemistry"},
    allow_productivity = true,
    main_product = "pm-RP-1",
    ingredients =
    {
        PM.ingredient("pm-low-sulfur-refined-kerosene", 25, "fluid"),
        PM.ingredient("pm-2-3-3-trimethylpentane", 5, "fluid"),
        PM.ingredient("solid-fuel", 10),
        PM.ingredient("pm-ruthenium-sulfide", 4),
        PM.catalyst_ingredient("pm-nickel-tungsten-catalyst", 4, 4)
    },
    results =
    {
        PM.product("pm-RP-1", "fluid"):amount(12.5):done(),
        PM.product("pm-nickel-tungsten-catalyst"):amount(4):catalyst(4):done()
    }
  },

--MARK: Rocket parts
  {
    type = "recipe",
    name = "pm-heat-shielding",
    enabled = false,
    energy_required = 9,
    categories = {"pm-advanced-crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-graphene", 8),
        PM.ingredient("pm-gold-wire", 12),
        PM.ingredient("pm-pheonlic-resin", 50, "fluid"),
        PM.ingredient("pm-liquid-silicone", 15, "fluid"),
        PM.ingredient("pm-aluminium-plate", 6),
        PM.ingredient("pm-mylar", 9)
    },
    results =
    {
        PM.product("pm-heat-shielding"):amount(3):done()
    }
  },
  {
    type = "recipe",
    name = "pm-rocket-nozzle-parts",
    enabled = false,
    energy_required = 15,
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("low-density-structure", 2),
        PM.ingredient("pm-tungsten-plate", 8),
        PM.ingredient("copper-plate", 8),
        PM.ingredient("pm-vulcanised-rubber", 12),
        PM.ingredient("pm-C103-plate", 4),
        PM.ingredient("pm-inconel-625-plate", 3)
    },
    results = 
    {
        PM.product("pm-rocket-nozzle-parts"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-rocket-cladding-parts",
    enabled = false,
    energy_required = 15,
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("low-density-structure", 2),
        PM.ingredient("pm-heat-shielding", 4),
        PM.ingredient("pm-aluminium-plate", 5),
        PM.ingredient("pm-uhrlumin-plate", 3),
        PM.ingredient("pm-lightweight-framing", 8),
    },
    results =
    {
        PM.product("pm-rocket-cladding-parts"):amount(2):done()
    }
  },

  {
    type = "recipe",
    name = "pm-liquid-rocket-fuel-tank",
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-RP-1", 12.5, "fluid"),
        PM.ingredient("pm-lightweight-panelling", 16),
        PM.ingredient("pm-corrosion-resistant-tubing", 24),
        PM.ingredient("pm-advanced-electric-engine-unit", 2),
        PM.ingredient("pm-heavyweight-framing", 8),
        PM.ingredient("pm-fluid-circuit", 4)
    },
    results =
    {
        PM.product("pm-liquid-rocket-fuel-tank"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-liquid-rocket-oxidiser-tank",
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-dinitrogen-tetroxide", 12.5, "fluid"),
        PM.ingredient("pm-lightweight-panelling", 16),
        PM.ingredient("pm-corrosion-resistant-tubing", 24),
        PM.ingredient("pm-advanced-electric-engine-unit", 2),
        PM.ingredient("pm-heavyweight-framing", 8),
        PM.ingredient("pm-fluid-circuit", 4)
    },
    results =
    {
        PM.product("pm-liquid-rocket-oxidiser-tank"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-liquid-oxygen-rocket-oxidiser-tank",
    icons = 
    {
      {
        icon = "__periodic-madness__/graphics/icons/liquid-rocket-oxidiser-tank.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/fluids/liquid-oxygen.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.33
      },
    },
    enabled = false,
    energy_required = 15,
    categories = {"crafting-with-fluid"},
    order = "ia",
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-liquid-oxygen", 10, "fluid"),
        PM.ingredient("pm-light-coolant", 20, "fluid"),
        PM.ingredient("pm-lightweight-panelling", 12),
        PM.ingredient("pm-cooling-plating", 12),
        PM.ingredient("pm-corrosion-resistant-tubing", 8),
        PM.ingredient("pm-advanced-electric-engine-unit", 2),
        PM.ingredient("pm-lightweight-framing", 8),
        PM.ingredient("pm-fluid-circuit", 4)
    },
    results =
    {
        PM.product("pm-liquid-rocket-oxidiser-tank"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ion-thruster-fuel-tank",
    enabled = false,
    energy_required = 20,
    categories = {"crafting-with-fluid"},
    allow_productivity = true,
    ingredients =
    {
        PM.ingredient("pm-xenon-gas", 50, "fluid"),
        PM.ingredient("pm-lightweight-panelling", 8),
        PM.ingredient("pm-cooling-plating", 10),
        PM.ingredient("pm-fluid-circuit", 2),
        PM.ingredient("pm-iodine", 6),
        PM.ingredient("pm-caesium-glass-ampule", 2)
    },
    results = 
    {
        PM.product("pm-ion-thruster-fuel-tank"):amount(2):done()
    }
  },
  {
    type = "recipe",
    name = "pm-ion-thruster",
    enabled = false,
    energy_required = 30,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-neodymium-magnet", 6),
        PM.ingredient("pm-boron", 25, "fluid"),
        PM.ingredient("pm-travelling-wave-erbium-amplifier-tube", 8),
        PM.ingredient("low-density-structure", 3),
        PM.ingredient("pm-advanced-electric-engine-unit", 1)
    },
    results = 
    {
        PM.product("pm-ion-thruster"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-nuclear-thruster",
    enabled = false,
    energy_required = 60,
    categories = {"crafting-with-fluid"},
    ingredients =
    {
        PM.ingredient("pm-liquid-hydrogen", 10, "fluid"),
        PM.ingredient("pm-light-coolant", 20, "fluid"),
        PM.ingredient("pm-radiation-resistant-tubing", 12),
        PM.ingredient("pm-advanced-electric-engine-unit", 2),
        PM.ingredient("low-density-structure", 6),
        PM.ingredient("pm-radiation-resistant-panelling", 24),
         PM.ingredient("pm-C103-plate", 3),
    },
    results = 
    {
        PM.product("pm-nuclear-thruster"):amount(1):done()
    }
  },

  {
    type = "recipe",
    name = "pm-space-processing-unit-rocket-control-unit",
    icons =
    {
      {
        icon = "__periodic-madness__/graphics/icons/rocket-control-unit.png",
        icon_size = 64,
      },
      {
        icon = "__periodic-madness__/graphics/icons/space-processing-unit.png",
        icon_size = 64,
        shift = {8, -8},
        scale = 0.23
      },
    },
    enabled = false,
    energy_required = 35,
    categories = {"crafting-with-fluid"},
    subgroup = "pm-rocket-parts",
    order = "da",
    allow_productivity = true,
    ingredients =
      {
        PM.ingredient("pm-CRT", 2),
        PM.ingredient("pm-space-processing-unit", 3),
        PM.ingredient("pm-light-lubricant", 8, "fluid"),
        PM.ingredient("pm-polyethylene-plastic", 4),
        PM.ingredient("pm-mylar", 2)
      },
    results = 
    {
      PM.product("pm-rocket-control-unit"):amount(2):done()
    }
  },
--MARK: Rocket launchables
  {
    type = "recipe",
    name = "pm-reusable-rocket-guidance-unit",
    enabled = false,
    energy_required = 30,
    ingredients =
    {
        PM.ingredient("pm-rocket-control-unit", 2),
        PM.ingredient("pm-gyroscope", 1),
        PM.ingredient("pm-advanced-processing-unit", 5),
        PM.ingredient("pm-travelling-wave-erbium-amplifier-tube", 4),
        PM.ingredient("low-density-structure", 2),
        PM.ingredient("pm-heat-shielding", 6)
    },
    results =
    {
        PM.product("pm-reusable-rocket-guidance-unit"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-reusable-rocket-part-unpacking",
    enabled = false,
    energy_required = 90,
    maximum_productivity = 2,
    main_product = "pm-rocket-control-unit",
    ingredients =
    {
        PM.ingredient("pm-reusable-rocket-part", 1)
    },
    results =
    {
        PM.product("pm-reusable-rocket-guidance-unit"):amount(1):chance(0.2):catalyst(1):done(),
        PM.product("pm-rocket-control-unit"):amount(1):chance(0.5):done(),
        PM.product("pm-rocket-cladding-parts"):amount(2):chance(0.5):done(),
        PM.product("pm-rocket-nozzle-parts"):amount(2):chance(0.5):done(),
    }
  },
  {
    type = "recipe",
    name = "pm-speed-beamcon-satellite",
    enabled = false,
    energy_required = 45,
    ingredients = 
    {
        PM.ingredient("pm-speed-module-6", 10),
        PM.ingredient("pm-gyroscope", 1),
        PM.ingredient("rocket-fuel", 25),
        PM.ingredient("pm-travelling-wave-erbium-amplifier-tube", 2),
        PM.ingredient("pm-heat-shielding", 10),
        PM.ingredient("pm-selenium-sulfur-battery", 15),
        PM.ingredient("pm-RTG", 1),
        PM.ingredient("pm-solar-panel-3", 12),
        PM.ingredient("low-density-structure", 8)
    },
    results = 
    {
        PM.product("pm-speed-beamcon-satellite"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-efficiency-beamcon-satellite",
    enabled = false,
    energy_required = 45,
    ingredients = 
    {
        PM.ingredient("pm-efficiency-module-6", 10),
        PM.ingredient("pm-gyroscope", 1),
        PM.ingredient("rocket-fuel", 25),
        PM.ingredient("pm-travelling-wave-erbium-amplifier-tube", 2),
        PM.ingredient("pm-heat-shielding", 10),
        PM.ingredient("pm-selenium-sulfur-battery", 15),
        PM.ingredient("pm-RTG", 1),
        PM.ingredient("pm-solar-panel-3", 12),
        PM.ingredient("low-density-structure", 8)
    },
    results = 
    {
        PM.product("pm-efficiency-beamcon-satellite"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-interplanetary-satellite",
    enabled = false,
    energy_required = 45,
    ingredients = 
    {
        PM.ingredient("pm-solar-panel-3", 20),
        PM.ingredient("rocket-fuel", 10),
        PM.ingredient("pm-gyroscope", 1),
        PM.ingredient("pm-radiation-resistant-panelling", 36),
        PM.ingredient("pm-mylar", 8),
        PM.ingredient("pm-space-processing-unit", 15),
        PM.ingredient("pm-selenium-sulfur-battery", 20),
        PM.ingredient("pm-rocket-control-unit", 5),
        PM.ingredient("pm-ion-thruster-fuel-tank", 5),
        PM.ingredient("pm-ion-thruster", 1)
    },
    results = 
    {
        PM.product("pm-interplanetary-satellite"):amount(1):done()
    }
  },
  {
    type = "recipe",
    name = "pm-deep-space-satellite",
    enabled = false,
    energy_required = 60,
    ingredients = 
    {
        PM.ingredient("pm-solar-panel-3", 15),
        PM.ingredient("rocket-fuel", 8),
        PM.ingredient("pm-gyroscope", 1),
        PM.ingredient("pm-radiation-resistant-panelling", 36),
        PM.ingredient("pm-mylar", 8),
        PM.ingredient("pm-space-processing-unit", 12),
        PM.ingredient("pm-selenium-sulfur-battery", 20),
        PM.ingredient("pm-rocket-control-unit", 5),
        PM.ingredient("pm-ion-thruster-fuel-tank", 3),
        PM.ingredient("pm-ion-thruster", 1),
        PM.ingredient("pm-nuclear-thruster-fuel-tank", 5),
        PM.ingredient("pm-nuclear-thruster", 1)
    },
    results = 
    {
        PM.product("pm-deep-space-satellite"):amount(1):done()
    }
  },

--MARK: Rocket recipes
  {
    type = "recipe",
    name = "pm-liquid-fuel-rocket-part",
    enabled = false,
    energy_required = 3,
    categories = {"rocket-building"},
    subgroup = "pm-rocket-recipes",
    order = "b",
    allow_productivity = true,
    ingredients = 
    {
        PM.ingredient("pm-liquid-rocket-fuel-tank", 5),
        PM.ingredient("pm-liquid-rocket-oxidiser-tank", 5),
        PM.ingredient("pm-rocket-control-unit", 5),
        PM.ingredient("pm-rocket-cladding-parts", 8),
        PM.ingredient("pm-rocket-nozzle-parts", 8)
    },
    results = 
    {
        PM.product("rocket-part"):amount(1):done()
    }
  }
})

data.raw["item"]["rocket-part"].subgroup = "pm-rocket-recipes"
data.raw["item"]["rocket-part"].order = "a"
data.raw["recipe"]["rocket-part"].hide_from_player_crafting = false
data.raw["recipe"]["rocket-part"].ingredients =
{
    PM.ingredient("rocket-fuel", 10),
    PM.ingredient("pm-rocket-control-unit", 5),
    PM.ingredient("pm-rocket-cladding-parts", 8),
    PM.ingredient("pm-rocket-nozzle-parts", 8)
}