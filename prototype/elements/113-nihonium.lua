data:extend({
    {
      type = "item",
      name = "pm-calcium-magneto-orbital-trap",
      icon_size = 64,
      icon = "__periodic-madness__/graphics/icons/mixed-astatine-MOT.png",
      pictures =
      {
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/icons/mixed-astatine-MOT.png",
              size = 64,
              scale = 0.5,
            },
            {
              filename = "__periodic-madness__/graphics/light/filled-MOT-light.png",
              flags = { "light" },
              draw_as_light = true,
              size = 64,
              scale = 0.5,
            },
          }
        },
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/icons/mixed-astatine-MOT-2.png",
              size = 64,
              scale = 0.5,
            },
            {
              filename = "__periodic-madness__/graphics/light/filled-MOT-2-light.png",
              flags = { "light" },
              draw_as_light = true,
              size = 64,
              scale = 0.5,
            },
          }
        },
      },
      subgroup = "pm-nihonium-ptm",
      order = "a",
      stack_size = 20
    },
    {
      type = "item",
      name = "pm-calcium-48",
      icon_size = 64,
      icon = "__periodic-madness__/graphics/icons/ores/calcium-ore-icon.png",
      pictures =
      {
        { filename = "__periodic-madness__/graphics/icons/ores/nickel-chunks.png",   size = 64, scale = 0.5 },
        { filename = "__periodic-madness__/graphics/icons/ores/nickel-chunks-2.png", size = 64, scale = 0.5 }
      },
      subgroup = "pm-nihonium-ptm",
      order = "a",
      stack_size = 100
    },
    {
        type = "item",
        name = "pm-nihonium-288",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/trace-dubnium.png",
        pictures =
        {
            { filename = "__periodic-madness__/graphics/icons/ores/trace-dubnium.png",   size = 64, scale = 0.5 },
            { filename = "__periodic-madness__/graphics/icons/ores/trace-dubnium-2.png", size = 64, scale = 0.5 },
            --{ filename = "__periodic-madness__/graphics/icons/ores/usable-dubnium-3.png", size = 64, scale = 0.5 },
        },
        subgroup = "pm-nihonium-ptm",
        order = "b",
        stack_size = 200
    },

    {
        type = "recipe",
        name = "pm-calcium-magneto-orbital-trap",
        enabled = false,
        energy_required = 20,
        categories = {"crafting-with-fluid"},
        ingredients =
        {
            PM.ingredient("pm-magneto-orbital-trap", 2),
            PM.ingredient("pm-calcium-ore", 100),
            PM.ingredient("pm-industrial-noble-gas", 25, "fluid")
        },
        results =
        {
            PM.product("pm-calcium-magneto-orbital-trap"):amount(2):done()
        }
    },
    {
        type = "recipe",
        name = "pm-calcium-isotope-centrifuging",
        enabled = false,
        energy_required = 10,
        categories = {"centrifuging"},
        main_product = "pm-calcium-48",
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-calcium-magneto-orbital-trap", 1)
        },
        results =
        {
            PM.product("pm-calcium-magneto-orbital-trap"):amount(1):chance(0, 0.902):catalyst(1):done(),
            PM.product("pm-magneto-orbital-trap"):amount(1):chance(0.902, 1):catalyst(1):done(),
            PM.product("pm-calcium-48"):amount(5):chance(0.902, 0.911):done(),
        }
    },
    {
        type = "recipe",
        name = "pm-nihonium-288",
        enabled = false,
        energy_required = 25,
        categories = {"ENOUGHISNEVER"},
        main_product = "pm-nihonium-288",
        ingredients =
        {
            PM.ingredient("pm-calcium-48", 5),
            PM.ingredient("pm-copernicium-277", 5, "fluid")
        },
        results =
        {
            PM.product("pm-calcium-48"):amount(4):chance(0, 0.35):done(),
            PM.product("pm-copernicium-277", "fluid"):amount(4):chance(0, 0.35):done(),
            PM.product("pm-nihonium-288"):amount(2):chance(0.35, 1):done()
        }
    },
})