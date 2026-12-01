data:extend({
    {
      type = "item",
      name = "pm-zinc-magneto-orbital-trap",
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
      subgroup = "pm-copernicium-tm",
      order = "a",
      stack_size = 20
    },
    {
      type = "item",
      name = "pm-zinc-70",
      icon_size = 64,
      icon = "__periodic-madness__/graphics/icons/ores/zinc-chunks.png",
      pictures =
      {
        { filename = "__periodic-madness__/graphics/icons/ores/nickel-chunks.png",   size = 64, scale = 0.5 },
        { filename = "__periodic-madness__/graphics/icons/ores/nickel-chunks-2.png", size = 64, scale = 0.5 }
      },
      subgroup = "pm-copernicium-tm",
      order = "a",
      stack_size = 100
    },

    {
        type = "fluid",
        name = "pm-copernicium-277",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/fluids/copernicium-277.png",
        subgroup = "pm-copernicium-tm",
        order = "b",
        default_temperature = 15,
        base_color = {r = 0.7, g = 1, b = 0.7},
        flow_color = {r = 0.7, g = 1, b = 0.7},
    },

    {
        type = "recipe",
        name = "pm-zinc-magneto-orbital-trap",
        enabled = false,
        energy_required = 20,
        categories = {"crafting-with-fluid"},
        ingredients =
        {
            PM.ingredient("pm-magneto-orbital-trap", 2),
            PM.ingredient("pm-zinc-plate", 100),
            PM.ingredient("pm-industrial-noble-gas", 25, "fluid")
        },
        results =
        {
            PM.product("pm-zinc-magneto-orbital-trap"):amount(2):done()
        }
    },
    {
        type = "recipe",
        name = "pm-zinc-isotope-centrifuging",
        enabled = false,
        energy_required = 10,
        categories = {"centrifuging"},
        main_product = "pm-zinc-70",
        allow_productivity = true,
        ingredients =
        {
            PM.ingredient("pm-zinc-magneto-orbital-trap", 1)
        },
        results =
        {
            PM.product("pm-zinc-magneto-orbital-trap"):amount(1):chance(0, 0.9939):catalyst(1):done(),
            PM.product("pm-magneto-orbital-trap"):amount(1):chance(0.9939, 1):catalyst(1):done(),
            PM.product("pm-zinc-70"):amount(5):chance(0.9939, 1):done(),
        }
    },
    {
        type = "recipe",
        name = "pm-copernicium-277",
        enabled = false,
        energy_required = 20,
        categories = {"ENOUGHISNEVER"},
        main_product = "pm-copernicium-277",
        ingredients =
        {
            PM.ingredient("pm-zinc-70", 10),
            PM.ingredient("pm-roetgenium-272", 7)
        },
        results =
        {
            PM.product("pm-zinc-70"):amount(8):chance(0, 0.3):done(),
            PM.product("pm-roetgenium-272"):amount(6):chance(0, 0.3):done(),
            PM.product("pm-copernicium-277", "fluid"):amount(4):chance(0.3, 1):done()
        }
    },
})