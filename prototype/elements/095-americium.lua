data:extend({
    {
        type = "item",
        name = "pm-mixed-americium-241",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-americium-ac",
        order = "a",
        stack_size = 200,
    },
    {
        type = "item",
        name = "pm-americium-241",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/uranium-233.png",
        subgroup = "pm-americium-ac",
        order = "b",
        stack_size = 100,
    },

    {
        type = "recipe",
        name = "pm-plutonium-241",
        enabled = false,
        energy_required = 12,
        categories = {"pm-cyclotroning"}, --put in industrial nuclear reactor
        ingredients = 
        {
            PM.ingredient("pm-plutonium-239", 6),
            PM.ingredient("pm-fissile-actinium-deposit", 3)
        },
        results = 
        {
            PM.product("pm-plutonium-241"):amount(7, 10):done()
        }
    },
    {
        type = "recipe",
        name = "pm-mixed-americium-241",
        enabled = false,
        energy_required = 4,
        categories = {"pm-beta-decay"},
        allow_productivity = true,
        main_product = "pm-mixed-americium-241",
        ingredients =
        {
            PM.ingredient("pm-plutonium-241", 4)
        },
        results = 
        {
            PM.product("pm-plutonium-241"):amount(2):chance(0, 0.5):catalyst(2):done(),
            PM.product("pm-mixed-americium-241"):amount(2):chance(0.5, 1):done()
        }
    },
    {
        type = "recipe",
        name = "pm-americium-241",
        enabled = false,
        energy_required = 32,
        categories = {"pm-reverberatory-smelting"},
        main_product = "pm-americium-241",
        ingredients =
        {
            PM.ingredient("pm-mixed-americium-241", 8),
            PM.ingredient("pm-molten-potassium-salts", 20, "fluid")
        },
        results =
        {
            PM.product("pm-americium-241"):amount(2, 6):done(),
            PM.product("pm-molten-potassium-salts", "fluid"):amount(12.5, 15):done(),
            PM.product("pm-plutonium-239"):amount(0, 3):chance(0.8):done(),
        }
    }
})