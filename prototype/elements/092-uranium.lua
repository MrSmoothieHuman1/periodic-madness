data:extend({
    {
        type = "item",
        name = "pm-uraninite",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-uranium-ac",
        order = "b",
        stack_size = 250,
    },
    {
        type = "item",
        name = "pm-carnotite",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-uranium-ac",
        order = "c",
        stack_size = 250,
    },
    {
        type = "item",
        name = "pm-autunite",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-uranium-ac",
        order = "d",
        stack_size = 250,
    },
    {
        type = "item",
        name = "pm-coffinite",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-uranium-ac",
        order = "e",
        stack_size = 250,
    },
    {
        type = "item",
        name = "pm-uranium-powder",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/emerald-dust.png",
        subgroup = "pm-uranium-ac",
        order = "f",
        stack_size = 350,
    },
    {
        type = "item",
        name = "pm-fine-uranium-powder",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/emerald-dust.png",
        subgroup = "pm-uranium-ac",
        order = "g",
        stack_size = 500,
    },
    {
        type = "item",
        name = "pm-yellowcake",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-uranium-ac",
        order = "h",
        stack_size = 200,
    },
    {
        type = "item",
        name = "pm-purified-uranium-oxide",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-uranium-ac",
        order = "i",
        stack_size = 200,
    },

    {
        type = "item",
        name = "pm-uranium-239",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-uranium-ac",
        order = "n",
        stack_size = 100,
    },
    {
        type = "item",
        name = "pm-uranium-233",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        fuel_value = "5GJ",
        fuel_categories = {"pm-uranium-233"},
        subgroup = "pm-uranium-ac",
        order = "k",
        stack_size = 100,
    },

    {
      type = "fluid",
      name = "pm-uranium-hexafluoride",
      icon_size = 64,
      icon = "__periodic-madness__/graphics/icons/fluids/liquid-mercury.png",
      subgroup = "pm-uranium-ac",
      order = "j",
      default_temperature = 15,
      base_color = {r = 0.6, g = 0.6, b = 0.6},
      flow_color = {r = 0.6, g = 0.6, b = 0.6}
    },

    {
        type = "recipe",
        name = "pm-uranium-deposit-seperation",
        enabled = false,
        energy_required = 16,
        categories = {"pm-mixing"},
        subgroup = "pm-uranium-ac",
        order = "a",
        allow_productivity = true,
        main_product = "pm-uraninite",
        ingredients = 
        {
            PM.ingredient("pm-fissile-actinium-deposit", 18),
            PM.ingredient("pm-chromic-acid", 100, "fluid"),
            PM.ingredient("sulfuric-acid", 50, "fluid")
        },
        results =
        {
            PM.product("pm-uraninite"):amount(3, 6):done(),
            PM.product("pm-carnotite"):amount(3, 6):done(),
            PM.product("pm-autunite"):amount(3, 6):done(),
            PM.product("pm-coffinite"):amount(3, 6):done(),
        }
    },
    {
        type = "recipe",
        name = "pm-uraninite-to-uranium-ore",
        enabled = false,
        energy_required = 12,
        categories = {"pm-crushing"},
        subgroup = "pm-uranium-ac",
        order = "ba",
        main_product = "uranium-ore",
        ingredients = 
        {
            PM.ingredient("pm-uraninite", 8),
            PM.ingredient("pm-vanadium-oxide-catalyst", 4)
        },
        results =
        {
            PM.product("uranium-ore"):amount(10):done(),
            PM.product("pm-vanadium-oxide-catalyst"):amount(4):chance(0, 0.75):done(),
            PM.product("pm-catalyst-container"):amount(4):chance(0.75, 1):done(),
            PM.product("pm-trace-thorium"):amount(0, 1):chance(0, 0.025):done()
        }
    },
    {
        type = "recipe",
        name = "pm-carnotite-to-uranium-ore",
        enabled = false,
        energy_required = 12,
        categories = {"pm-washing"},
        subgroup = "pm-uranium-ac",
        order = "ca",
        main_product = "uranium-ore",
        ingredients = 
        {
            PM.ingredient("pm-carnotite", 8),
            PM.ingredient("pm-cobalt-catalyst", 4)
        },
        results =
        {
            PM.product("uranium-ore"):amount(6):done(),
            PM.product("pm-cobalt-catalyst"):amount(4):chance(0, 0.8):done(),
            PM.product("pm-catalyst-container"):amount(4):chance(0.8, 1):done(),
            PM.product("pm-barium-ore"):amount(0, 2):chance(0, 0.056):done()
        }
    },
    {
        type = "recipe",
        name = "pm-autunite-to-uranium-ore",
        enabled = false,
        energy_required = 12,
        categories = {"pm-acids"},
        subgroup = "pm-uranium-ac",
        order = "da",
        main_product = "uranium-ore",
        ingredients = 
        {
            PM.ingredient("pm-autunite", 8),
            PM.ingredient("pm-yttrium-catalyst", 4)
        },
        results =
        {
            PM.product("uranium-ore"):amount(8):done(),
            PM.product("pm-yttrium-catalyst"):amount(4):chance(0, 0.85):done(),
            PM.product("pm-catalyst-container"):amount(4):chance(0.85, 1):done(),
            PM.product("pm-phosphate-rock"):amount(0, 2):chance(0, 0.04):done()
        }
    },
    {
        type = "recipe",
        name = "pm-coffinite-to-uranium-ore",
        enabled = false,
        energy_required = 12,
        categories = {"pm-electrolysis"},
        subgroup = "pm-uranium-ac",
        order = "ca",
        main_product = "uranium-ore",
        ingredients = 
        {
            PM.ingredient("pm-coffinite", 8),
            PM.ingredient("pm-rhenium-platinum-catalyst", 4)
        },
        results =
        {
            PM.product("uranium-ore"):amount(6):done(),
            PM.product("pm-rhenium-platinum-catalyst"):amount(4):chance(0, 0.9):done(),
            PM.product("pm-catalyst-container"):amount(4):chance(0.9, 1):done(),
            PM.product("pm-ferrosilicon"):amount(0, 1):chance(0, 0.067):done() --six sayvan
        }
    },
    {
        type = "recipe",
        name = "pm-uranium-powder",
        enabled = false,
        energy_required = 6,
        categories = {"pm-crushing"},
        main_product = "pm-uranium-powder",
        ingredients = 
        {
            PM.ingredient("uranium-ore", 15)
        },
        results =
        {
            PM.product("pm-uranium-powder"):amount(20, 25):done(),
            PM.product("pm-fine-uranium-powder"):amount(0, 5):done()
        }
    },
    {
        type = "recipe",
        name = "pm-fine-uranium-powder",
        enabled = false,
        energy_required = 3,
        categories = {"pm-crushing"},
        allow_productivity = true,
        main_product = "pm-fine-uranium-powder",
        ingredients = 
        {
            PM.ingredient("pm-uranium-powder", 10)
        },
        results =
        {
            PM.product("pm-fine-uranium-powder"):amount(8, 16):done(),
        }
    },
    {
        type = "recipe",
        name = "pm-yellowcake",
        enabled = false,
        energy_required = 32,
        categories = {"pm-leaching"},
        main_product = "pm-yellowcake",
        ingredients =
        {
            PM.ingredient("pm-fine-uranium-powder", 30),
            PM.ingredient("pm-rubidium", 5),
            PM.ingredient("pm-beryllium-plate", 5)
        },
        results =
        {
            PM.product("pm-yellowcake"):amount(10, 12):done(),
            PM.product("pm-rubidium"):amount(1, 3):done(),
            PM.product("pm-beryllium-plate"):amount(1, 3):done()
        }
    },

    {
        type = "recipe",
        name = "pm-sodium-diuranate-seperation",
        enabled = false,
        energy_required = 18,
        categories = {"centrifuging"},
        main_product = "pm-yellowcake",
        ingredients = 
        {
            PM.ingredient("pm-sodium-diuranate", 9),
            PM.ingredient("sulfuric-acid", 7.5, "fluid"),
            PM.ingredient("pm-nitric-acid", 7.5, "fluid")
        },
        results = 
        {
            PM.product("pm-yellowcake"):amount(6, 8):done(),
            PM.product("uranium-ore"):amount(1, 3):done(),
            PM.product("uranium-235"):amount(1):chance(0.01):done()
        }
    },

--MARK: Isotopes
    {
        type = "recipe",
        name = "pm-purified-uranium-oxide",
        enabled = false,
        energy_required = 16,
        categories = {"pm-blast-smelting"},
        ingredients = 
        {
            PM.ingredient("pm-yellowcake", 8),
        },
        results = 
        {
            PM.product("pm-purified-uranium-oxide"):amount(4, 6):done()
        }
    },
    {
        type = "recipe",
        name = "pm-uranium-hexafluoride",
        enabled = false,
        energy_required = 8,
        categories = {"chemistry"},
        ingredients =
        {
            PM.ingredient("pm-purified-uranium-oxide", 10),
            PM.ingredient("pm-flourine", 5),
            PM.ingredient("pm-hydroflouric-acid", 10, "fluid")
        },
        results =
        {
            PM.product("pm-uranium-hexafluoride", "fluid"):amount(20):done()
        }
    },
    {
        type = "recipe",
        name = "pm-low-purity-uranium-hexafluoride-centrifuging",
        enabled = false,
        energy_required = 3,
        categories = {"centrifuging"},
        main_product = "uranium-235",
        ingredients =
        {
            PM.ingredient("pm-uranium-hexafluoride", 10, "fluid"),
        },
        results =
        {
            PM.product("pm-uranium-hexafluoride", "fluid"):amount(9):done(),
            PM.product("uranium-238"):amount(1):chance(0, 0.98):done(),
            PM.product("uranium-235"):amount(1):chance(0.98, 1):done()
        }
    },

    {
        type = "recipe",
        name = "pm-uranium-233",
        enabled = false,
        energy_required = 12,
        categories = {"pm-beta-decay"},
        main_product = "pm-uranium-233",
        allow_productivity = true,
        ingredients = 
        {
            PM.ingredient("pm-protactinium-233", 6),
        },
        results =
        {
            PM.product("pm-uranium-233"):amount(3):chance(0, 0.5):done(),
            PM.product("pm-protactinium-233"):amount(3):chance(0.5, 1):catalyst(3):done()
        }
    },
})

data.raw["item"]["uranium-ore"].subgroup = "pm-uranium-ac"
data.raw["item"]["uranium-ore"].order = "eb"
data.raw["item"]["uranium-235"].subgroup = "pm-uranium-ac"
data.raw["item"]["uranium-235"].order = "l"
data.raw["item"]["uranium-238"].subgroup = "pm-uranium-ac"
data.raw["item"]["uranium-238"].order = "m"
data.raw["item"]["uranium-fuel-cell"].subgroup = "pm-uranium-ac"
data.raw["item"]["uranium-fuel-cell"].order = "d"
data.raw["item"]["depleted-uranium-fuel-cell"].subgroup = "pm-uranium-ac"
data.raw["item"]["depleted-uranium-fuel-cell"].order = "e"
data.raw["item"]["nuclear-fuel"] = nil
data.raw["item"]["nuclear-fuel"] = nil
data.raw["recipe"]["uranium-processing"] = nil
data.raw["recipe"]["uranium-processing"] = nil
data.raw["recipe"]["kovarex-enrichment-process"].subgroup = "pm-uranium-ac"
data.raw["recipe"]["kovarex-enrichment-process"].order = "b"
data.raw["recipe"]["uranium-fuel-cell"].subgroup = "pm-uranium-ac"
data.raw["recipe"]["uranium-fuel-cell"].order = "c"
data.raw["recipe"]["nuclear-fuel-reprocessing"].subgroup = "pm-uranium-ac"
data.raw["recipe"]["nuclear-fuel-reprocessing"].order = "d"
data.raw["recipe"]["nuclear-fuel"] = nil
data.raw["recipe"]["nuclear-fuel"] = nil