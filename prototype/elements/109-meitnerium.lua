data:extend({
    {
      type = "item",
      name = "pm-iron-magneto-orbital-trap",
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
      subgroup = "pm-meitnerium-tm",
      order = "a",
      stack_size = 20
    },
    {
      type = "item",
      name = "pm-iron-58",
      icon_size = 64,
      icon = "__periodic-madness__/graphics/icons/ores/iron-chunks.png",
      pictures =
      {
        { filename = "__periodic-madness__/graphics/icons/ores/iron-chunks.png",   size = 64, scale = 0.5 },
        { filename = "__periodic-madness__/graphics/icons/ores/iron-chunks-2.png", size = 64, scale = 0.5 }
      },
      subgroup = "pm-meitnerium-tm",
      order = "b",
      stack_size = 100
    },
    {
        type = "item",
        name = "pm-meitnerium-266",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/trace-dubnium.png",
        pictures =
        {
            { filename = "__periodic-madness__/graphics/icons/ores/trace-dubnium.png",   size = 64, scale = 0.5 },
            { filename = "__periodic-madness__/graphics/icons/ores/trace-dubnium-2.png", size = 64, scale = 0.5 },
            --{ filename = "__periodic-madness__/graphics/icons/ores/usable-dubnium-3.png", size = 64, scale = 0.5 },
        },
        subgroup = "pm-meitnerium-tm",
        order = "b",
        stack_size = 200
    },


    {
        type = "recipe",
        name = "pm-iron-magneto-orbital-trap",
        enabled = false,
        energy_required = 20,
        categories = {"crafting-with-fluid"},
        ingredients =
        {
            PM.ingredient("pm-magneto-orbital-trap", 2),
            PM.ingredient("iron-plate", 50),
            PM.ingredient("pm-industrial-noble-gas", 25, "fluid")
        },
        results =
        {
            PM.product("pm-iron-magneto-orbital-trap"):amount(2):done()
        }
    },
    {
        type = "recipe",
        name = "pm-iron-isotope-centrifuging",
        enabled = false,
        energy_required = 10,
        categories = {"centrifuging"},
        main_product = "pm-iron-58",
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-iron-magneto-orbital-trap", 1)
        },
        results =
        {
            PM.product("pm-iron-magneto-orbital-trap"):amount(1):chance(0, 0.9175):catalyst(1):done(),
            PM.product("pm-magneto-orbital-trap"):amount(1):chance(0.9175, 0.9175 + 0.028):catalyst(1):done(),
            PM.product("pm-iron-58"):amount(5):chance(0.9175, 0.9175 + 0.028):done()
        }
    },
    {
        type = "recipe",
        name = "pm-meitnerium-266",
        enabled = false,
        energy_required = 7.5,
        categories = {"ENOUGHISNEVER"},
        main_product = "pm-meitnerium-266",
        ingredients =
        {
            PM.ingredient("pm-iron-58", 12),
            PM.ingredient("pm-hassium-270", 8)
        },
        results =
        {
            PM.product("pm-iron-58"):amount(10):chance(0, 0.15):done(),
            PM.product("pm-hassium-270"):amount(7):chance(0, 0.15):done(),
            PM.product("pm-meitnerium-266"):amount(6):chance(0.15, 1):done()
        }
    },
})