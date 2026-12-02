data:extend({

    {
        type = "recipe",
        name = "pm-hydrazine",
        enabled = false,
        energy_required = 12,
        categories = {"oil-refining"},
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-potassium-permanganate", 10),
            PM.ingredient("pm-petrol", 90, "fluid"),
            PM.ingredient("pm-ammonia-gas", 30, "fluid")
        },
        results =
        {
            PM.product("pm-hydrazine", "fluid"):amount(50):done(),
            PM.product("water", "fluid"):amount(50, 100):done()
        }
    },

    {
        type = "recipe",
        name = "pm-neptunium-IV-oxalate",
        enabled = false,
        energy_required = 24,
        categories = {"pm-mixing"},
        main_product = "pm-neptunium-IV-oxalate",
        ingredients =
        {
            PM.ingredient("pm-fissile-actinium-deposit", 16),
            PM.ingredient("pm-hydrazine", 25, "fluid"),
            PM.ingredient("pm-nitric-acid", 15, "fluid"),
            PM.ingredient("pm-ion-exchange-beads", 20)
        },
        results =
        {
            PM.product("pm-neptunium-IV-oxalate"):amount(2, 6):done(),
            PM.product("pm-neptunium-V-oxalate"):amount(1, 5):done(),
            PM.product("pm-ion-exchange-beads"):amount(10, 15):catalyst(15):done(),
        }
    }
})