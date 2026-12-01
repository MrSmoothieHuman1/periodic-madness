data:extend({
    {
      type = "item",
      name = "pm-nickel-magneto-orbital-trap",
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
      subgroup = "pm-darmstadium-tm",
      order = "a",
      stack_size = 20
    },
    {
      type = "item",
      name = "pm-nickel-62",
      icon_size = 64,
      icon = "__periodic-madness__/graphics/icons/ores/nickel-chunks.png",
      pictures =
      {
        { filename = "__periodic-madness__/graphics/icons/ores/nickel-chunks.png",   size = 64, scale = 0.5 },
        { filename = "__periodic-madness__/graphics/icons/ores/nickel-chunks-2.png", size = 64, scale = 0.5 }
      },
      subgroup = "pm-darmstadium-tm",
      order = "b",
      stack_size = 100
    },
    {
        type = "item",
        name = "pm-darmstadium-269",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/trace-dubnium.png",
        pictures =
        {
            { filename = "__periodic-madness__/graphics/icons/ores/trace-dubnium.png",   size = 64, scale = 0.5 },
            { filename = "__periodic-madness__/graphics/icons/ores/trace-dubnium-2.png", size = 64, scale = 0.5 },
            --{ filename = "__periodic-madness__/graphics/icons/ores/usable-dubnium-3.png", size = 64, scale = 0.5 },
        },
        subgroup = "pm-darmstadium-tm",
        order = "b",
        stack_size = 200
    },

    {
        type = "recipe",
        name = "pm-nickel-magneto-orbital-trap",
        enabled = false,
        energy_required = 20,
        categories = {"crafting-with-fluid"},
        ingredients =
        {
            PM.ingredient("pm-magneto-orbital-trap", 2),
            PM.ingredient("pm-nickel-plate", 75),
            PM.ingredient("pm-industrial-noble-gas", 25, "fluid")
        },
        results =
        {
            PM.product("pm-nickel-magneto-orbital-trap"):amount(2):done()
        }
    },
    {
        type = "recipe",
        name = "pm-nickel-isotope-centrifuging",
        enabled = false,
        energy_required = 10,
        categories = {"centrifuging"},
        main_product = "pm-nickel-62",
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-nickel-magneto-orbital-trap", 1)
        },
        results =
        {
            PM.product("pm-nickel-magneto-orbital-trap"):amount(1):chance(0, 0.902):catalyst(1):done(),
            PM.product("pm-magneto-orbital-trap"):amount(1):chance(0.902, 0.938):catalyst(1):done(),
            PM.product("pm-nickel-62"):amount(5):chance(0.902, 0.938):done(),
            PM.product("pm-nickel-64"):amount(5):chance(0.902, 0.911):done(),
        }
    },
    {
        type = "recipe",
        name = "pm-darmstadium-269",
        enabled = false,
        energy_required = 10,
        categories = {"ENOUGHISNEVER"},
        main_product = "pm-darmstadium-269",
        ingredients =
        {
            PM.ingredient("pm-nickel-62", 12),
            PM.ingredient("pm-meitnerium-266", 8)
        },
        results =
        {
            PM.product("pm-nickel-62"):amount(10):chance(0, 0.2):done(),
            PM.product("pm-meitnerium-266"):amount(7):chance(0, 0.2):done(),
            PM.product("pm-darmstadium-269"):amount(6):chance(0.2, 1):done()
        }
    },
})