data:extend({
    {
        type = "item",
        name = "pm-mixed-plutonium-239",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-plutonium-ac",
        order = "a",
        stack_size = 200,
    },
    {
        type = "item",
        name = "pm-plutonium-239",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-plutonium-ac",
        order = "b",
        stack_size = 100,
    },
    {
        type = "item",
        name = "pm-plutonium-241",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-plutonium-ac",
        order = "c",
        stack_size = 100,
    },

    {
        type = "recipe",
        name = "pm-uranium-239",
        enabled = false,
        energy_required = 12,
        categories = {"pm-cyclotroning"}, --put in industrial nuclear reactor
        ingredients = 
        {
            PM.ingredient("uranium-238", 8),
            PM.ingredient("pm-fissile-actinium-deposit", 4)
        },
        results = 
        {
            PM.product("pm-uranium-239"):amount(8, 12):done()
        }
    },
    {
        type = "recipe",
        name = "pm-neptunium-239",
        enabled = false,
        energy_required = 4,
        categories = {"pm-beta-decay"},
        allow_productivity = true,
        main_product = "pm-neptunium-239",
        ingredients =
        {
            PM.ingredient("pm-uranium-239", 4)
        },
        results = 
        {
            PM.product("pm-uranium-239"):amount(2):chance(0, 0.5):catalyst(2):done(),
            PM.product("pm-neptunium-239"):amount(2):chance(0.5, 1):done()
        }
    },
    {
        type = "recipe",
        name = "pm-mixed-plutonium-239",
        enabled = false,
        energy_required = 8,
        categories = {"pm-beta-decay"},
        allow_productivity = true,
        main_product = "pm-mixed-plutonium-239",
        ingredients =
        {
            PM.ingredient("pm-neptunium-239", 4)
        },
        results =
        {
            PM.product("pm-neptunium-239"):amount(2):chance(0, 0.5):catalyst(2):done(),
            PM.product("pm-mixed-plutonium-239"):amount(2):chance(0.5, 1):done()
        }
    },
    {
        type = "recipe",
        name = "pm-plutonium-239",
        enabled = false,
        energy_required = 32,
        categories = {"pm-reverberatory-smelting"},
        main_product = "pm-plutonium-239",
        ingredients =
        {
            PM.ingredient("pm-mixed-plutonium-239", 8),
            PM.ingredient("pm-molten-potassium-salts", 20, "fluid")
        },
        results =
        {
            PM.product("pm-plutonium-239"):amount(2, 6):done(),
            PM.product("pm-molten-potassium-salts", "fluid"):amount(12.5, 15):done(),
            PM.product("uranium-238"):amount(0, 3):chance(0.66):done(),
            PM.product("pm-uranium-233"):amount(0, 1):chance(0.03):done()
        }
    }
})