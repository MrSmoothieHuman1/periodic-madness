data:extend({
    {
      type = "item",
      name = "pm-manganese-54",
      icon_size = 64,
      icon = "__periodic-madness__/graphics/icons/ores/manganese-ore-icon.png",
      pictures =
      {
        {filename = "__periodic-madness__/graphics/icons/ores/manganese-ore-icon.png", size = 64, scale = 0.5},
        {filename = "__periodic-madness__/graphics/icons/ores/manganese-ore-icon-2.png", size = 64, scale = 0.5},
        {filename = "__periodic-madness__/graphics/icons/ores/manganese-ore-icon-3.png", size = 64, scale = 0.5},
        {filename = "__periodic-madness__/graphics/icons/ores/manganese-ore-icon-4.png", size = 64, scale = 0.5},
      },
      subgroup = "pm-bohrium-tm",
      order = "a",
      custom_tooltip_fields =
      {
        {
          name = {"pm-tooltips.beta-decay"},
          value = {"", "[img=item.pm-polonium-210]", {"item-name.pm-chromium-54"}}
        },
      },
      stack_size = 100
    },
    {
      type = "item",
      name = "pm-chromium-54",
      icon_size = 64,
      icon = "__periodic-madness__/graphics/icons/ores/chromium-ore-icon.png",
      pictures =
      {
        {filename = "__periodic-madness__/graphics/icons/ores/chromium-ore-icon.png", size = 64, scale = 0.5},
        --{filename = "__periodic-madness__/graphics/icons/ores/chromium-ore-icon-2.png", size = 64, scale = 0.5}, i forgot to commit it, whoops
        {filename = "__periodic-madness__/graphics/icons/ores/chromium-ore-icon-3.png", size = 64, scale = 0.5},
        {filename = "__periodic-madness__/graphics/icons/ores/chromium-ore-icon-4.png", size = 64, scale = 0.5}
      },
      subgroup = "pm-bohrium-tm",
      order = "b",
      stack_size = 100,
    },
    {
        type = "item",
        name = "pm-bohrium-262",
        icon_size = 64,
        icon = "__periodic-madness__/graphics/icons/ores/trace-dubnium.png",
        pictures =
        {
            { filename = "__periodic-madness__/graphics/icons/ores/trace-dubnium.png",   size = 64, scale = 0.5 },
            { filename = "__periodic-madness__/graphics/icons/ores/trace-dubnium-2.png", size = 64, scale = 0.5 },
            --{ filename = "__periodic-madness__/graphics/icons/ores/usable-dubnium-3.png", size = 64, scale = 0.5 },
        },
        subgroup = "pm-bohrium-tm",
        order = "c",
        stack_size = 200
    },

    {
      type = "recipe",
      name = "pm-manganese-54",
      enabled = false,
      categories = {"pm-cyclotroning"},
      ingredients =
      {
        PM.ingredient("pm-manganese-plate", 5),
      },
      results = 
      {
        PM.product("pm-manganese-54"):amount(5):done()
      }
    },
    {
      type = "recipe",
      name = "pm-chromium-54",
      enabled = false,
      energy_required = 15,
      categories = {"pm-beta-decay"},
      allow_productivity = true,
      main_product = "pm-chromium-54",
      ingredients = 
      {
        PM.ingredient("pm-manganese-54", 4)
      },
      results =
      {
        PM.product("pm-manganese-54"):amount(2):chance(0, 0.5):catalyst(2):done(),
        PM.product("pm-chromium-54"):amount(2):chance(0.5, 1):done()
      }
    },
    {
        type = "recipe",
        name = "pm-bohrium-262",
        enabled = false,
        energy_required = 2.5,
        categories = {"ENOUGHISNEVER"},
        main_product = "pm-bohrium-262",
        ingredients =
        {
            PM.ingredient("pm-chromium-54", 12),
            PM.ingredient("pm-seaborgium-263", 8)
        },
        results =
        {
            PM.product("pm-chromium-54"):amount(10):chance(0, 0.05):done(),
            PM.product("pm-seaborgium-263"):amount(7):chance(0, 0.05):done(),
            PM.product("pm-bohrium-262"):amount(6):chance(0.05, 1):done()
        }
    },

})