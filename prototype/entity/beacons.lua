local hit_effects = require("__base__.prototypes.entity.hit-effects")
local sounds = require("__base__.prototypes.entity.sounds")
data:extend({

    {
        type = "beacon",
        name = "pm-hub-beacon",
        icon = "__periodic-madness__/graphics/icons/buildings/hub-beacon.png",
        flags = {"placeable-player", "player-creation"},
        minable = {mining_time = 1, result = "pm-hub-beacon"},
        fast_replaceable_group = "beacon",
        max_health = 550,
        map_color = {135, 163, 185},
        corpse = "beacon-remnants",
        dying_explosion = "beacon-explosion",
        collision_box = {{-2.2, -2.2}, {2.2, 2.2}},
        selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
        damaged_trigger_effect = hit_effects.entity(),
        drawing_box_vertical_extension = 0.7,
        allowed_effects = {"consumption", "speed", "pollution"},
        allowed_module_categories = {"speed", "productivity", "efficiency"},
        graphics_set = require("prototype.entity.beacon-graphics.hub-beacon-graphics"),
        radius_visualisation_picture =
        {
          filename = "__base__/graphics/entity/beacon/beacon-radius-visualization.png",
          priority = "extra-high-no-scale",
          width = 10,
          height = 10
        },
        supply_area_distance = 7,
        energy_source =
        {
          type = "electric",
          usage_priority = "secondary-input"
        },
        impact_categories = {"metal"},
        open_sound = {filename = "__base__/sound/open-close/beacon-open.ogg", volume = 0.4},
        close_sound = {filename = "__base__/sound/open-close/beacon-close.ogg", volume = 0.4},
        working_sound =
        {
          sound =
          {
            variations = sound_variations("__base__/sound/beacon", 2, 0.3),
            audible_distance_modifier = 0.33,
          },
          max_sounds_per_prototype = 3
        },
        energy_usage = "500kW",
        distribution_effectivity = 0.5,
        distribution_effectivity_bonus_per_quality_level = 0.1,
        profile =
        {
            1, --1 beacon
            0.5, --2 beacoon
            0.25, --3 beacooon
            0.125, --4 beacoooon
            0.125 / 2, --5 beacoooon
            0.125 / 4, --6 beacoooooon
            0.125 / 8, --7 beacooooooon
            0.125 / 16, --8 beacoooooooon
            0.125 / 32, --9 beacooooooooon
            0.125 / 64, --10 beacoooooooooon
            0.125 / 128, --11 beacooooooooooon
            0.125 / 256 --12 beacoooooooooooon
        },
        beacon_counter = "same_type",
        module_slots = 6,
        icons_positioning =
        {
          {inventory_index = defines.inventory.beacon_modules, shift = {0, 0}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 6}
        },
        water_reflection =
        {
          pictures =
          {
            filename = "__base__/graphics/entity/beacon/beacon-reflection.png",
            priority = "extra-high",
            width = 18,
            height = 29,
            shift = util.by_pixel(0, 55),
            variation_count = 1,
            scale = 5
          },
          rotate = false,
          orientation_to_variation = false
        }
    },
    {
        type = "beacon",
        name = "pm-proximity-beacon",
        icon = "__base__/graphics/icons/beacon.png",
        flags = {"placeable-player", "player-creation"},
        minable = {mining_time = 0.45, result = "pm-proximity-beacon"},
        map_color = {119, 156, 178},
        fast_replaceable_group = "beacon",
        max_health = 150,
        corpse = "beacon-remnants",
        dying_explosion = "beacon-explosion",
        collision_box = {{-0.8, -0.8}, {0.8, 0.8}},
        selection_box = {{-1, -1}, {1, 1}},
        damaged_trigger_effect = hit_effects.entity(),
        drawing_box_vertical_extension = 0.7,
        allowed_effects = {"consumption", "speed", "pollution"},
        allowed_module_categories = {"speed", "productivity", "efficiency"},
        graphics_set = require("prototype.entity.beacon-graphics.proximity-beacon-graphics"),
        radius_visualisation_picture =
        {
          filename = "__base__/graphics/entity/beacon/beacon-radius-visualization.png",
          priority = "extra-high-no-scale",
          width = 10,
          height = 10
        },
        supply_area_distance = 2,
        energy_source =
        {
          type = "electric",
          usage_priority = "secondary-input"
        },
        impact_categories = {"metal"},
        open_sound = {filename = "__base__/sound/open-close/beacon-open.ogg", volume = 0.4},
        close_sound = {filename = "__base__/sound/open-close/beacon-close.ogg", volume = 0.4},
        working_sound =
        {
          sound =
          {
            variations = sound_variations("__base__/sound/beacon", 2, 0.3),
            audible_distance_modifier = 0.33,
          },
          max_sounds_per_prototype = 3
        },
        energy_usage = "1MW",
        distribution_effectivity = 2,
        distribution_effectivity_bonus_per_quality_level = 0.25,
        profile =
        {
            1,
            0.7071, 0.5, 0.4082, 0.3535, 0.3162, 0.2886, 0.2672, 0.25, 0.2357,
            0.2236, 0.2132, 0.2041, 0.1961, 0.1889, 0.1825, 0.1767, 0.1714, 0.1666, 0.1622,
            0.1581, 0.1543, 0.1507, 0.1474, 0.1443, 0.1414, 0.1386, 0.136, 0.1336, 0.1313,
            0.129, 0.127, 0.125, 0.123, 0.1212, 0.1195, 0.1178, 0.1162, 0.1147, 0.1132,
            0.1118, 0.1104, 0.1091, 0.1078, 0.1066, 0.1054, 0.1042, 0.1031, 0.102, 0.101,
            0.1
            -- normal beacon distribution but with every other number cut out
        },
        beacon_counter = "total",
        module_slots = 2,
        icons_positioning =
        {
          {inventory_index = defines.inventory.beacon_modules, shift = {0, 0}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 2}
        },
        water_reflection =
        {
          pictures =
          {
            filename = "__base__/graphics/entity/beacon/beacon-reflection.png",
            priority = "extra-high",
            width = 18,
            height = 29,
            shift = util.by_pixel(0, 55),
            variation_count = 1,
            scale = 5
          },
          rotate = false,
          orientation_to_variation = false
        }
      },
      {
        type = "beacon",
        name = "pm-beacon-2",
        icon = "__periodic-madness__/graphics/icons/buildings/beacon-2.png",
        flags = {"placeable-player", "player-creation"},
        minable = {mining_time = 0.75, result = "pm-beacon-2"},
        fast_replaceable_group = "beacon",
        map_color = {123, 141, 156},
        max_health = 400,
        corpse = "beacon-remnants",
        dying_explosion = "beacon-explosion",
        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        damaged_trigger_effect = hit_effects.entity(),
        drawing_box_vertical_extension = 0.7,
        allowed_effects = {"consumption", "speed", "pollution"},
        allowed_module_categories = {"speed", "productivity", "efficiency"},
        graphics_set = require("prototype.entity.beacon-graphics.beacon-2-graphics"),
        radius_visualisation_picture =
        {
          filename = "__base__/graphics/entity/beacon/beacon-radius-visualization.png",
          priority = "extra-high-no-scale",
          width = 10,
          height = 10
        },
        supply_area_distance = 3,
        energy_source =
        {
          type = "electric",
          usage_priority = "secondary-input"
        },
        impact_categories = {"metal"},
        open_sound = {filename = "__base__/sound/open-close/beacon-open.ogg", volume = 0.4},
        close_sound = {filename = "__base__/sound/open-close/beacon-close.ogg", volume = 0.4},
        working_sound =
        {
          sound =
          {
            variations = sound_variations("__base__/sound/beacon", 2, 0.3),
            audible_distance_modifier = 0.33,
          },
          max_sounds_per_prototype = 3
        },
        energy_usage = "500kW",
        distribution_effectivity = 1.5,
        distribution_effectivity_bonus_per_quality_level = 0.25,
        profile = 
        {
          1,
          0.7071, 0.5773, 0.5, 0.4472, 0.4082, 0.3779, 0.3535, 0.3333, 0.3162, 0.3015, 0.2886, 0.2773, 0.2672, 0.2581, 0.25,
          0.2425, 0.2357, 0.2294, 0.2236, 0.2182, 0.2132, 0.2085, 0.2041, 0.2, 0.1961, 0.1924, 0.1889, 0.1856, 0.1825, 0.1796,
          0.1767, 0.174, 0.1714, 0.169, 0.1666, 0.1643, 0.1622, 0.1601, 0.1581, 0.1561, 0.1543, 0.1524, 0.1507, 0.149, 0.1474,
          0.1458, 0.1443, 0.1428, 0.1414, 0.14, 0.1386, 0.1373, 0.136, 0.1348, 0.1336, 0.1324, 0.1313, 0.1301, 0.129, 0.128,
          0.127, 0.1259, 0.125, 0.124, 0.123, 0.1221, 0.1212, 0.1203, 0.1195, 0.1186, 0.1178, 0.117, 0.1162, 0.1154, 0.1147,
          0.1139, 0.1132, 0.1125, 0.1118, 0.1111, 0.1104, 0.1097, 0.1091, 0.1084, 0.1078, 0.1072, 0.1066, 0.1059, 0.1054,
          0.1048, 0.1042, 0.1036, 0.1031, 0.1025, 0.102, 0.1015, 0.101, 0.1005,
          0.1
        },
        beacon_counter = "same_type",
        module_slots = 3,
        icons_positioning =
        {
          {inventory_index = defines.inventory.beacon_modules, shift = {0, 0}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 3}
        },
        water_reflection =
        {
          pictures =
          {
            filename = "__base__/graphics/entity/beacon/beacon-reflection.png",
            priority = "extra-high",
            width = 18,
            height = 29,
            shift = util.by_pixel(0, 55),
            variation_count = 1,
            scale = 5
          },
          rotate = false,
          orientation_to_variation = false
        }
      },
      {
        type = "beacon",
        name = "pm-coil-heater",
        icon = "__periodic-madness__/graphics/icons/buildings/coil-heater.png",
        flags = {"placeable-player", "player-creation"},
        minable = {mining_time = 0.25, result = "pm-coil-heater"},
        map_color = {141, 96, 96},
        max_health = 400,
        corpse = "beacon-remnants",
        dying_explosion = "beacon-explosion",
        collision_box = {{-0.4, -0.4}, {0.4, 0.4}},
        selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
        damaged_trigger_effect = hit_effects.entity(),
        drawing_box_vertical_extension = 0.7,
        allowed_module_categories = {"pm-heating-coils"},
        allowed_effects = {"consumption", "speed", "pollution"},
        graphics_set =
        {
          module_icons_suppressed = false,
          animation_progress = 1,
          module_tint_mode = "mix", -- "single-module"
          no_modules_tint = {0.66, 0, 0},
          random_animation_offset = false,
          apply_module_tint = "secondary",
          -- light = { shift = {0, 0}, color = {1, 1, 1}, intensity = 1, size = 3 },
          animation_list =
            {
              {
                render_layer = "object",
                secondary_draw_order = 0,
                always_draw = true,
                animation =
                {
                  filename = "__periodic-madness__/graphics/entities/buildings/coil-heater/coil-heater-cover.png",
                  width = 64,
                  height = 101,
                  scale = 0.5,
                  shift = util.by_pixel(0, -11)
                }
              },
              {
                render_layer = "object-under",
                secondary_draw_order = 127,
                always_draw = true,
                animation =
                {
                  layers =
                  {
                    {
                      filename = "__periodic-madness__/graphics/entities/buildings/coil-heater/coil-heater-body.png",
                      width = 64,
                      height = 101,
                      scale = 0.5,
                      shift = util.by_pixel(0, -12)
                    },
                  }
                }
              },
            },
             module_visualisations =
            {
              {
              art_style = "pm-heat-coil",
              use_for_empty_slots = false,
              slots =
              {
                {
                  {
                    has_empty_slot = false,
                    render_layer = "object",
                    secondary_draw_order = -1,
                    pictures =
                    {
                      filename = "__periodic-madness__/graphics/entities/buildings/coil-heater/coil-heater-coil.png",
                      width = 64,
                      height = 101,
                      scale = 0.5,
                      shift = util.by_pixel(0, -12)
                    }
                  },
                  {
                    apply_module_tint = "primary",
                    render_layer = "object",
                    secondary_draw_order = -1,
                    pictures =
                    {
                      filename = "__periodic-madness__/graphics/entities/buildings/coil-heater/coil-heater-coil-mask.png",
                      width = 64,
                      height = 101,
                      scale = 0.5,
                      shift = util.by_pixel(0, -12)
                    }
                  },
                }
              }
            }
          }
        },
        radius_visualisation_picture =
        {
          filename = "__base__/graphics/entity/beacon/beacon-radius-visualization.png",
          tint = {0.75, 0, 0},
          priority = "extra-high-no-scale",
          width = 10,
          height = 10
        },
        supply_area_distance = 1,
        energy_source =
        {
          type = "void",
        },
        impact_categories = {"metal"},
        open_sound = {filename = "__base__/sound/open-close/steam-open.ogg", volume = 0.4},
        close_sound = {filename = "__base__/sound/open-close/steam-close.ogg", volume = 0.4},
        working_sound =
        {
          sound =
          {
            variations = sound_variations("__base__/sound/beacon", 2, 0.3),
            audible_distance_modifier = 0.33,
          },
          max_sounds_per_prototype = 3
        },
        distribution_effectivity = 1,
        distribution_effectivity_bonus_per_quality_level = 0.1,
        energy_usage = "1kW",
        profile = 
        {
        },
        beacon_counter = "same_type",
        module_slots = 1,
        icons_positioning =
        {
          {inventory_index = defines.inventory.beacon_modules, shift = {0, 0}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 1}
        },
      },
--MARK: Beamcon
    {
        type = "beacon",
        name = "pm-beamcon-platform",
        icon = "__periodic-madness__/graphics/icons/buildings/beamcon-platform.png",
        flags = {"placeable-player", "player-creation"},
        minable = {mining_time = 0.45, result = "pm-beamcon-platform"},
        map_color = {96, 121, 146},
        fast_replaceable_group = "beacon",
        max_health = 150,
        corpse = "beacon-remnants",
        dying_explosion = "beacon-explosion",
        collision_box = {{-1.8, -1.8}, {1.8, 1.8}},
        selection_box = {{-2.0, -2.0}, {2.0, 2.0}},
        damaged_trigger_effect = hit_effects.entity(),
        drawing_box_vertical_extension = 0.7,
        allowed_module_categories = {"pm-beamcon-speed", "pm-beamcon-efficiency"},
        allowed_effects = {"speed", "consumption"},
        graphics_set =
        {
          module_icons_suppressed = false,
          animation_progress = 1,
          module_tint_mode = "mix", -- "single-module"
          no_modules_tint = {0.66, 0, 0},
          random_animation_offset = false,
          apply_module_tint = "secondary",
          -- light = { shift = {0, 0}, color = {1, 1, 1}, intensity = 1, size = 3 },
          animation_list =
            {
              {
                render_layer = "object",
                secondary_draw_order = 0,
                always_draw = true,
                animation =
                {
                    layers = 
                    {
                        {
                            filename = "__periodic-madness__/graphics/entities/buildings/beamcon-platform/beamcon-platform.png",
                            width = 256,
                            height = 275,
                            shift = util.by_pixel(0, -6),
                            scale = 0.5,
                        },
                        {
                            filename = "__periodic-madness__/graphics/entities/buildings/beamcon-platform/beamcon-platform-shadow.png",
                            width = 256,
                            height = 275,
                            shift = util.by_pixel(19, -6),
                            draw_as_shadow = true,
                            scale = 0.5,
                        },
                    }
                }
              },
            --[[module_visualisations =
            {
              {
              art_style = "pm-heat-coil",
              use_for_empty_slots = false,
              slots =
              {
                {
                  {
                    has_empty_slot = false,
                    render_layer = "object",
                    secondary_draw_order = -1,
                    pictures =
                    {
                      filename = "__periodic-madness__/graphics/entities/buildings/coil-heater/coil-heater-coil.png",
                      width = 64,
                      height = 101,
                      scale = 0.5,
                      shift = util.by_pixel(0, -12)
                    }
                  },
                  {
                    apply_module_tint = "primary",
                    render_layer = "object",
                    secondary_draw_order = -1,
                    pictures =
                    {
                      filename = "__periodic-madness__/graphics/entities/buildings/coil-heater/coil-heater-coil-mask.png",
                      width = 64,
                      height = 101,
                      scale = 0.5,
                      shift = util.by_pixel(0, -12)
                    }
                  },
                }
              }
            }--]]
          }
        },
        radius_visualisation_picture =
        {
          filename = "__base__/graphics/entity/beacon/beacon-radius-visualization.png",
          priority = "extra-high-no-scale",
          width = 10,
          height = 10
        },
        supply_area_distance = 64,
        energy_source =
        {
          type = "electric",
          usage_priority = "secondary-input"
        },
        impact_categories = {"metal"},
        open_sound = {filename = "__base__/sound/open-close/beacon-open.ogg", volume = 0.4},
        close_sound = {filename = "__base__/sound/open-close/beacon-close.ogg", volume = 0.4},
        working_sound =
        {
          sound =
          {
            variations = sound_variations("__base__/sound/beacon", 2, 0.3),
            audible_distance_modifier = 0.33,
          },
          max_sounds_per_prototype = 3
        },
        energy_usage = "2MW",
        distribution_effectivity = 25,
        distribution_effectivity_bonus_per_quality_level = 0.25,
        profile =
        {
            1, 1, 1, 1, 1, 1, 1, 1, 8/9, 8/10, 8/11, 8/12, 8/13, 8/14, 8/15, 8/16, 8/17, 8/18, 8/19, 8/20,
            8/21, 8/22, 8/23, 8/24, 8/25, 8/26, 8/27, 8/28, 8/29, 8/30,
            8/31, 8/32, 8/33, 8/34, 8/35, 8/36, 8/37, 8/38, 8/39, 8/40,
            8/41, 8/42, 8/43, 8/44, 8/45, 8/46, 8/47, 8/48, 8/49, 8/50,
            8/51, 8/52, 8/53, 8/54, 8/55, 8/56, 8/57, 8/58, 8/59, 8/60,
            8/61, 8/62, 8/63, 8/64, 0
            -- 8 is gotten from 200/0.25, because 200% effetivity is the end goal
        },
        beacon_counter = "same_type",
        module_slots = 1,
        icons_positioning =
        {
          {inventory_index = defines.inventory.beacon_modules, shift = {0, 0}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 2, scale = 0.75}
        },
        water_reflection =
        {
          pictures =
          {
            filename = "__base__/graphics/entity/beacon/beacon-reflection.png",
            priority = "extra-high",
            width = 18,
            height = 29,
            shift = util.by_pixel(0, 55),
            variation_count = 1,
            scale = 5
          },
          rotate = false,
          orientation_to_variation = false
        }
      },

--MARK: Prod beacon
     {
        type = "beacon",
        name = "pm-gamma-beacon",
        icon = "__periodic-madness__/graphics/icons/buildings/beacon-2.png",
        flags = {"placeable-player", "player-creation"},
        minable = {mining_time = 1, result = "pm-beacon-2"},
        fast_replaceable_group = "beacon",
        max_health = 750,
        corpse = "beacon-remnants",
        dying_explosion = "beacon-explosion",
        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        damaged_trigger_effect = hit_effects.entity(),
        drawing_box_vertical_extension = 0.7,
        allowed_effects = {"productivity"},
        graphics_set = require("prototype.entity.beacon-graphics.beacon-2-graphics"),
        radius_visualisation_picture =
        {
          filename = "__base__/graphics/entity/beacon/beacon-radius-visualization.png",
          priority = "extra-high-no-scale",
          width = 10,
          height = 10
        },
        supply_area_distance = 8,
        energy_source =
        {
          type = "electric",
          usage_priority = "secondary-input"
        },
        impact_categories = {"metal"},
        open_sound = {filename = "__base__/sound/open-close/beacon-open.ogg", volume = 0.4},
        close_sound = {filename = "__base__/sound/open-close/beacon-close.ogg", volume = 0.4},
        working_sound =
        {
          sound =
          {
            variations = sound_variations("__base__/sound/beacon", 2, 0.3),
            audible_distance_modifier = 0.33,
          },
          max_sounds_per_prototype = 3
        },
        energy_usage = "500kW",
        distribution_effectivity = 1,
        distribution_effectivity_bonus_per_quality_level = 0.25,
        profile = 
        {
          1, 0
        },
        beacon_counter = "same_type",
        module_slots = 1,
        icons_positioning =
        {
          {inventory_index = defines.inventory.beacon_modules, shift = {0, 0}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 3}
        },
        water_reflection =
        {
          pictures =
          {
            filename = "__base__/graphics/entity/beacon/beacon-reflection.png",
            priority = "extra-high",
            width = 18,
            height = 29,
            shift = util.by_pixel(0, 55),
            variation_count = 1,
            scale = 5
          },
          rotate = false,
          orientation_to_variation = false
        }
      },
})

data.raw["beacon"]["beacon"].distribution_effectivity = 1
data.raw["beacon"]["beacon"].module_slots = 3
data.raw["beacon"]["beacon"].map_color = {123, 141, 156}
data.raw["beacon"]["beacon"].minable = {mining_time = 0.5, result = "beacon"}
data.raw["beacon"]["beacon"].allowed_module_categories = {"speed", "productivity", "efficiency"}
data.raw["beacon"]["beacon"].next_upgrade = "pm-beacon-2"
data.raw["beacon"]["beacon"].icons_positioning =
  {
    {inventory_index = defines.inventory.beacon_modules, shift = {0, 0}, multi_row_initial_height_modifier = -0.3, max_icons_per_row = 3}
  }

local coil_profile = {}
for i = 1, 50 do
    table.insert(coil_profile, 1.05^i)
end
data.raw["beacon"]["pm-coil-heater"].profile = coil_profile