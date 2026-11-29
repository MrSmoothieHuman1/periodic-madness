data:extend({
--MARK: Polonium reactor
    {
        type = "reactor",
        name = "pm-polonium-reactor",
        icon = "__periodic-madness__/graphics/icons/buildings/polonium-reactor.png",
        icon_size = 128,
        flags = { "placeable-neutral", "player-creation" },
        minable = { mining_time = 0.7, result = "pm-polonium-reactor" },
        map_color = {0.639, 0.635, 0.243},
        max_health = 250,
        corpse = "nuclear-reactor-remnants",
        dying_explosion  = "nuclear-reactor-explosion",
        consumption = "40MW",
        neighbour_bonus = 0.25,
        neighbour_connectable =
        {
          connections =
          {
            { location = { position = {  0,   -2.5 }, direction = defines.direction.north }, category = "pm-polonium-reactor", neighbour_category = {"pm-polonium-reactor"} },
            { location = { position = {  2.5,  0   }, direction = defines.direction.east  }, category = "pm-polonium-reactor", neighbour_category = {"pm-polonium-reactor"} },
            { location = { position = {  0,    2.5 }, direction = defines.direction.south }, category = "pm-polonium-reactor", neighbour_category = {"pm-polonium-reactor"} },
            { location = { position = { -2.5,  0   }, direction = defines.direction.west  }, category = "pm-polonium-reactor", neighbour_category = {"pm-polonium-reactor"} },
          }
        },
        energy_source =
        {
          type = "burner",
          fuel_categories = {"pm-polonium"},
          effectivity = 1,
          fuel_inventory_size = 1,
          burnt_inventory_size = 1,
          emissions_per_minute = {pollution = 15},
          light_flicker =
          {
            color = { 0, 0, 0 },
            minimum_intensity = 0.7,
            maximum_intensity = 0.95
          }
        },
        working_sound =
        {
          sound =
          {
            {
              filename = "__base__/sound/nuclear-reactor-1.ogg",
              volume = 0.55
            },
            {
              filename = "__base__/sound/nuclear-reactor-2.ogg",
              volume = 0.55
            }
          },
          max_sounds_per_type = 3,
          fade_in_ticks = 4,
          fade_out_ticks = 20
        },

        meltdown_action =
        {
          type = "direct",
          action_delivery =
          {
            type = "instant",
            target_effects =
            {
              {
                type = "create-entity",
                entity_name = "atomic-rocket"
              }
            }
          }
        },
        collision_box = { { -2.3, -2.3 }, { 2.3, 2.3 } },
        selection_box = { { -2.5, -2.5 }, { 2.5, 2.5 } },
        lower_layer_picture =
        {
          filename = "__base__/graphics/entity/nuclear-reactor/reactor-pipes.png",
          width = 320,
          height = 316,
          scale = 0.5,
          shift = util.by_pixel(-1, -5)
        },
        heat_lower_layer_picture = apply_heat_pipe_glow{
	    		filename = "__base__/graphics/entity/nuclear-reactor/reactor-pipes-heated.png",
	    		width = 320,
	    		height = 316,
	    		scale = 0.5,
	    		shift = util.by_pixel(-0.5, -4.5)
	    	}--[[@as data.Sprite]],
        working_light_picture =
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/entities/buildings/polonium-reactor/polonium-reactor.png",
              width = 320,
              height = 320,
              line_length = 6,
              frame_count = 24,
              animation_speed = 0.5,
              scale = 0.5,
              shift = util.by_pixel(-5, -7)
            },
            {
              filename = "__periodic-madness__/graphics/entities/buildings/polonium-reactor/polonium-reactor-shadow.png",
              width = 320,
              height = 320,
              line_length = 1,
              frame_count = 1,
              repeat_count = 24,
              scale = 0.5,
              shift = { 1.625, 0 },
              draw_as_shadow = true
            }
          }
        },
        picture =
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/entities/buildings/polonium-reactor/polonium-reactor.png",
              width = 320,
              height = 320,
              frame_count = 1,
              scale = 0.5,
              shift = util.by_pixel(-5, -7)
            },
            {
              filename = "__periodic-madness__/graphics/entities/buildings/polonium-reactor/polonium-reactor-shadow.png",
              width = 320,
              height = 320,
              scale = 0.5,
              shift = { 1.625, 0 },
              draw_as_shadow = true
            }
          }
        },
        connection_patches_connected =
        {
          sheet =
          {
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches.png",
            width = 64,
            height = 64,
            variation_count = 12,
            scale = 0.5
          }
        },

        connection_patches_disconnected =
        {
          sheet =
          {
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches.png",
            width = 64,
            height = 64,
            variation_count = 12,
            y = 64,
            scale = 0.5
          }
        },

        heat_connection_patches_connected =
        {
          sheet = apply_heat_pipe_glow{
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches-heated.png",
            width = 64,
            height = 64,
            variation_count = 12,
            scale = 0.5
          }--[[@as data.SpriteSheet]]
        },

        heat_connection_patches_disconnected =
        {
          sheet = apply_heat_pipe_glow{
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches-heated.png",
            width = 64,
            height = 64,
            variation_count = 12,
            y = 64,
            scale = 0.5
          }--[[@as data.SpriteSheet]]
        },
        heat_buffer =
        {
          max_temperature = 850,
          specific_heat = "10MJ",
          max_transfer = "10GW",
          minimum_glow_temperature = 500,
          connections =
          {
            {
              position = { -2, -2 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 0, -2 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 2, -2 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 2, -2 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2, 0 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2, 2 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2, 2 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { 0, 2 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { -2, 2 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { -2, 2 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -2, 0 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -2, -2 },
              direction = defines.direction.west --[[@as int]]
            }
          },
        },
    },
--MARK: Thorium reactor
    {
        type = "reactor",
        name = "pm-molten-salt-thorium-reactor",
        icon = "__periodic-madness__/graphics/icons/buildings/thorium-salt-reactor.png",
        icon_size = 64,
        flags = { "placeable-neutral", "player-creation" },
        minable = { mining_time = 2, result = "pm-molten-salt-thorium-reactor" },
        max_health = 1500,
        map_color = {0.243, 0.557, 0.639},
        corpse = "nuclear-reactor-remnants",
        dying_explosion  = "nuclear-reactor-explosion",
        consumption = "60MW",
        neighbour_bonus = 0.25,
        default_fuel_glow_color = {0.659, 0.965, 1},
        energy_source =
        {
          type = "fluid",
          fluid_usage_per_tick = 5/60,
          scale_fluid_usage = true,
          burns_fluid = true,
          light_flicker =
          {
            color = {0, 0, 0}
          },
          fluid_box =
          {
            volume = 250,
            pipe_covers = pipecoverspictures(),
            pipe_connections =
            {
              {flow_direction = "input-output", direction = defines.direction.west, position = {-2.5, 1.5}},
              {flow_direction = "input-output", direction = defines.direction.east, position = {2.5, -1.5}}
            },
            production_type = "input",
            filter = "pm-liquid-thorium-fluoride"
          },
          spent_fluid = 
          {
            name = "pm-liquid-thorium-fluoride-waste",
            amount = 0.25,
          },
          output_fluid_box =
          {
            volume = 500,
            pipe_covers = pipecoverspictures(),
            pipe_connections =
            {
              {flow_direction = "input-output", direction = defines.direction.west, position = {-2.5, -1.5}},
              {flow_direction = "input-output", direction = defines.direction.east, position = {2.5, 1.5}}
            },
            production_type = "output",
            filter = "pm-liquid-thorium-fluoride-waste"
          },
          emissions_per_minute = {pollution = 1},
        },
        working_sound =
        {
          sound =
          {
            {
              filename = "__base__/sound/nuclear-reactor-1.ogg",
              volume = 0.55
            },
            {
              filename = "__base__/sound/nuclear-reactor-2.ogg",
              volume = 0.55
            }
          },
          max_sounds_per_type = 3,
          fade_in_ticks = 4,
          fade_out_ticks = 20
        },
        meltdown_action =
        {
          type = "direct",
          action_delivery =
          {
            type = "instant",
            target_effects =
            {
              {
                type = "create-entity",
                entity_name = "atomic-rocket"
              }
            }
          }
        },
        collision_box = { { -2.8, -2.8 }, { 2.8, 2.8 } },
        selection_box = { { -3, -3 }, { 3, 3 } },
        --[[lower_layer_picture =
        {
          filename = "__base__/graphics/entity/nuclear-reactor/reactor-pipes.png",
          width = 320,
          height = 316,
          scale = 0.25,
          shift = util.by_pixel(-1, -5)
        },
        heat_lower_layer_picture = apply_heat_pipe_glow{
	    		filename = "__base__/graphics/entity/nuclear-reactor/reactor-pipes-heated.png",
	    		width = 320,
	    		height = 316,
	    		scale = 0.25,
	    		shift = util.by_pixel(-0.5, -4.5)
	    	}--[[@as data.Sprite]]--]]
        working_light_picture =
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/entities/buildings/thorium-salt-reactor/thorium-salt-reactor-working-glow.png",
              width = 384,
              height = 424,
              --line_length = 6,
              --frame_count = 24,
              animation_speed = 0.5,
              scale = 0.5,
              draw_as_glow = true,
              shift = util.by_pixel(0, -6),
            },
            {
              filename = "__periodic-madness__/graphics/entities/buildings/thorium-salt-reactor/thorium-salt-reactor-working-light.png",
              width = 384,
              height = 424,
              --line_length = 6,
              --frame_count = 24,
              animation_speed = 0.5,
              scale = 0.5,
              draw_as_light = true,
              shift = util.by_pixel(0, -6),
            },
          }
        },
        picture =
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/entities/buildings/thorium-salt-reactor/thorium-salt-reactor.png",
              width = 384,
              height = 424,
              frame_count = 1,
              shift = util.by_pixel(0, -6),
              scale = 0.5,
            },
            {
              filename = "__periodic-madness__/graphics/entities/buildings/thorium-salt-reactor/thorium-salt-reactor-shadow.png",
              width = 384,
              height = 424,
              frame_count = 1,
              scale = 0.5,
              shift = util.by_pixel(96, 0),
              draw_as_shadow = true
            }
          }
        },
        connection_patches_connected =
        {
          sheet =
          {
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches.png",
            width = 64,
            height = 64,
            variation_count = 12,
            scale = 0.5
          }
        },

        connection_patches_disconnected =
        {
          sheet =
          {
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches.png",
            width = 64,
            height = 64,
            variation_count = 12,
            y = 64,
            scale = 0.5
          }
        },

        heat_connection_patches_connected =
        {
          sheet = apply_heat_pipe_glow{
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches-heated.png",
            width = 64,
            height = 64,
            variation_count = 12,
            scale = 0.5
          }--[[@as data.SpriteSheet]]
        },
        heat_connection_patches_disconnected =
        {
          sheet = apply_heat_pipe_glow{
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches-heated.png",
            width = 64,
            height = 64,
            variation_count = 12,
            y = 64,
            scale = 0.5
          }--[[@as data.SpriteSheet]]
        },
        neighbour_connectable =
        {
            connections =
            {
                {location = {position = {-2.5, -3}, direction = defines.direction.north}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {2.5, -3}, direction = defines.direction.north}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},

                {location = {position = {3, -2.5}, direction = defines.direction.east}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {3, 0.5}, direction = defines.direction.east}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-uranium-233-reactor"}},
                {location = {position = {3, -0.5}, direction = defines.direction.east}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-uranium-233-reactor"}},
                {location = {position = {3, 2.5}, direction = defines.direction.east}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                
                {location = {position = {2.5, 3}, direction = defines.direction.south}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {-2.5, 3}, direction = defines.direction.south}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                
                {location = {position = {-3, 2.5}, direction = defines.direction.west}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {-3, 0.5}, direction = defines.direction.west}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-uranium-233-reactor"}},
                {location = {position = {-3, -0.5}, direction = defines.direction.west}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-uranium-233-reactor"}},
                {location = {position = {-3, -2.5}, direction = defines.direction.west}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
            }
        },
        heat_buffer =
        {
          max_temperature = 1500,
          specific_heat = "10MJ",
          max_transfer = "10GW",
          minimum_glow_temperature = 750,
          connections =
          {
            {
              position = { -2.5, -2.5 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 2.5, -2.5 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 2.5, -2.5 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2.5, 0.5 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2.5, -0.5 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2.5, 2.5 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2.5, 2.5 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { -2.5, 2.5 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { -2.5, 2.5 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -2.5, 0.5 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -2.5, -0.5 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -2.5, -2.5 },
              direction = defines.direction.west --[[@as int]]
            }
          },
        },
    },
--MARK: Uranium-233 reactor
    {
        type = "reactor",
        name = "pm-uranium-233-reactor",
        icon = "__periodic-madness__/graphics/icons/buildings/uranium-233-reactor.png",
        icon_size = 64,
        flags = { "placeable-neutral", "player-creation" },
        minable = { mining_time = 1.5, result = "pm-uranium-233-reactor" },
        map_color = {0.376, 0.639, 0.243},
        max_health = 1000,
        corpse = "nuclear-reactor-remnants",
        dying_explosion  = "nuclear-reactor-explosion",
        consumption = "15MW",
        neighbour_bonus = 0.15,
        default_fuel_glow_color = {0.431, 1, 0.494},
        energy_source =
        {
          type = "burner",
          fuel_inventory_size = 1,
          burnt_inventory_size = 0,
          fuel_categories = {"pm-uranium-233"},
          effectivity = 1,
          light_flicker =
          {
            color = {0, 0, 0}
          },
          emissions_per_minute = {pollution = 2.5},
        },
        working_sound =
        {
          sound =
          {
            {
              filename = "__base__/sound/nuclear-reactor-1.ogg",
              volume = 0.55
            },
            {
              filename = "__base__/sound/nuclear-reactor-2.ogg",
              volume = 0.55
            }
          },
          max_sounds_per_type = 3,
          fade_in_ticks = 4,
          fade_out_ticks = 20
        },
        meltdown_action =
        {
          type = "direct",
          action_delivery =
          {
            type = "instant",
            target_effects =
            {
              {
                type = "create-entity",
                entity_name = "atomic-rocket"
              }
            }
          }
        },
        collision_box = { { -1.4, -1.4 }, { 1.4, 1.4 } },
        selection_box = { { -1.5, -1.5 }, { 1.5, 1.5 } },
        --[[lower_layer_picture =
        {
          filename = "__base__/graphics/entity/nuclear-reactor/reactor-pipes.png",
          width = 320,
          height = 316,
          scale = 0.5,
          shift = util.by_pixel(-1, -5)
        },
        heat_lower_layer_picture = apply_heat_pipe_glow{
	    		filename = "__base__/graphics/entity/nuclear-reactor/reactor-pipes-heated.png",
	    		width = 320,
	    		height = 316,
	    		scale = 0.5,
	    		shift = util.by_pixel(-0.5, -4.5)
	    	}--[[@as data.Sprite]]--]]
        working_light_picture =
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/entities/buildings/uranium-233-reactor/uranium-233-reactor-working-glow.png",
              width = 192,
              height = 210,
              animation_speed = 0.5,
              scale = 0.5,
              draw_as_glow = true,
              shift = util.by_pixel(-0, -8)
            },
            {
              filename = "__periodic-madness__/graphics/entities/buildings/uranium-233-reactor/uranium-233-reactor-working-light.png",
              width = 192,
              height = 210,
              animation_speed = 0.5,
              scale = 0.5,
              draw_as_light = true,
              shift = util.by_pixel(-0, -8)
            },
          }
        },
        picture =
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/entities/buildings/uranium-233-reactor/uranium-233-reactor.png",
              width = 192,
              height = 210,
              frame_count = 1,
              shift = util.by_pixel(0, -8),
              scale = 0.5,
            },
            --[[{
              filename = "__periodic-madness__/graphics/entities/buildings/polonium-reactor/polonium-reactor-shadow.png",
              width = 320,
              height = 320,
              scale = 0.5,
              shift = { 1.625, 0 },
              draw_as_shadow = true
            }--]]
          }
        },
        connection_patches_connected =
        {
          sheet =
          {
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches.png",
            width = 64,
            height = 64,
            variation_count = 12,
            scale = 0.5
          }
        },

        connection_patches_disconnected =
        {
          sheet =
          {
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches.png",
            width = 64,
            height = 64,
            variation_count = 12,
            y = 64,
            scale = 0.5
          }
        },

        heat_connection_patches_connected =
        {
          sheet = apply_heat_pipe_glow{
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches-heated.png",
            width = 64,
            height = 64,
            variation_count = 12,
            scale = 0.5
          }--[[@as data.SpriteSheet]]
        },
        heat_connection_patches_disconnected =
        {
          sheet = apply_heat_pipe_glow{
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches-heated.png",
            width = 64,
            height = 64,
            variation_count = 12,
            y = 64,
            scale = 0.5
          }--[[@as data.SpriteSheet]]
        },
        neighbour_connectable =
        {
            connections =
            {
                {location = {position = {-1, -1.5}, direction = defines.direction.north}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {0, -1.5}, direction = defines.direction.north}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {1, -1.5}, direction = defines.direction.north}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},

                {location = {position = {1.5, -1}, direction = defines.direction.east}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {1.5, 0}, direction = defines.direction.east}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {1.5, 1}, direction = defines.direction.east}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},

                {location = {position = {1, 1.5}, direction = defines.direction.south}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {0, 1.5}, direction = defines.direction.south}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {-1, 1.5}, direction = defines.direction.south}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},

                {location = {position = {-1.5, 1}, direction = defines.direction.west}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {-1.5, 0}, direction = defines.direction.west}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {-1.5, -1}, direction = defines.direction.west}, category = "pm-uranium-233-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
            }
        },
        heat_buffer =
        {
          max_temperature = 1500,
          specific_heat = "10MJ",
          max_transfer = "10GW",
          minimum_glow_temperature = 750,
          connections =
          {
            {
              position = { -1, -1 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 0, -1 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 1, -1 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 1, -1 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 1, 0 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 1, 1 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 1, 1 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { -1, 1 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { 0, 1 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { -1, 1 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -1, 0 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -1, -1 },
              direction = defines.direction.west --[[@as int]]
            }
          },
        },
    },
--MARK: Omnireactor
    {
        type = "reactor",
        name = "pm-omni-reactor",
        icon = "__periodic-madness__/graphics/icons/buildings/thorium-salt-reactor.png",
        icon_size = 64,
        flags = { "placeable-neutral", "player-creation" },
        minable = { mining_time = 2, result = "pm-molten-salt-thorium-reactor" },
        max_health = 2000,
        map_color = {0.243, 0.557, 0.639},
        corpse = "nuclear-reactor-remnants",
        dying_explosion  = "nuclear-reactor-explosion",
        consumption = "100MW",
        neighbour_bonus = 0.5,
        default_fuel_glow_color = {0.659, 0.965, 1},
        energy_source =
        {
          type = "burner",
          burner_usage = "pm-omnireactor",
          effectivity = 1.25,
          fuel_inventory_size = 3,
          burnt_inventory_size = 3,
          fuel_categories = {"pm-polonium", "pm-strontium", "pm-uranium-233", "pm-neptunium", "pm-plutonium", "pm-protactinium-231", "pm-thorium-fuel-rods"}
        },
        working_sound =
        {
          sound =
          {
            {
              filename = "__base__/sound/nuclear-reactor-1.ogg",
              volume = 0.55
            },
            {
              filename = "__base__/sound/nuclear-reactor-2.ogg",
              volume = 0.55
            }
          },
          max_sounds_per_type = 3,
          fade_in_ticks = 4,
          fade_out_ticks = 20
        },
        meltdown_action =
        {
          type = "direct",
          action_delivery =
          {
            type = "instant",
            target_effects =
            {
              {
                type = "create-entity",
                entity_name = "atomic-rocket"
              }
            }
          }
        },
        collision_box = { { -3.8, -3.8 }, { 3.8, 3.8 } },
        selection_box = { { -4, -4 }, { 4, 4 } },
        --[[lower_layer_picture =
        {
          filename = "__base__/graphics/entity/nuclear-reactor/reactor-pipes.png",
          width = 320,
          height = 316,
          scale = 0.25,
          shift = util.by_pixel(-1, -5)
        },
        heat_lower_layer_picture = apply_heat_pipe_glow{
	    		filename = "__base__/graphics/entity/nuclear-reactor/reactor-pipes-heated.png",
	    		width = 320,
	    		height = 316,
	    		scale = 0.25,
	    		shift = util.by_pixel(-0.5, -4.5)
	    	}--[[@as data.Sprite]]--]]
        working_light_picture =
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/entities/buildings/thorium-salt-reactor/thorium-salt-reactor-working-glow.png",
              width = 384,
              height = 424,
              --line_length = 6,
              --frame_count = 24,
              animation_speed = 0.5,
              scale = 0.5,
              draw_as_glow = true,
              shift = util.by_pixel(0, -6),
            },
            {
              filename = "__periodic-madness__/graphics/entities/buildings/thorium-salt-reactor/thorium-salt-reactor-working-light.png",
              width = 384,
              height = 424,
              --line_length = 6,
              --frame_count = 24,
              animation_speed = 0.5,
              scale = 0.5,
              draw_as_light = true,
              shift = util.by_pixel(0, -6),
            },
          }
        },
        picture =
        {
          layers =
          {
            {
              filename = "__periodic-madness__/graphics/entities/buildings/thorium-salt-reactor/thorium-salt-reactor.png",
              width = 384,
              height = 424,
              frame_count = 1,
              shift = util.by_pixel(0, -6),
              scale = 0.5,
            },
            {
              filename = "__periodic-madness__/graphics/entities/buildings/thorium-salt-reactor/thorium-salt-reactor-shadow.png",
              width = 384,
              height = 424,
              frame_count = 1,
              scale = 0.5,
              shift = util.by_pixel(96, 0),
              draw_as_shadow = true
            }
          }
        },
        connection_patches_connected =
        {
          sheet =
          {
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches.png",
            width = 64,
            height = 64,
            variation_count = 12,
            scale = 0.5
          }
        },

        connection_patches_disconnected =
        {
          sheet =
          {
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches.png",
            width = 64,
            height = 64,
            variation_count = 12,
            y = 64,
            scale = 0.5
          }
        },

        heat_connection_patches_connected =
        {
          sheet = apply_heat_pipe_glow{
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches-heated.png",
            width = 64,
            height = 64,
            variation_count = 12,
            scale = 0.5
          }--[[@as data.SpriteSheet]]
        },
        heat_connection_patches_disconnected =
        {
          sheet = apply_heat_pipe_glow{
            filename = "__base__/graphics/entity/nuclear-reactor/reactor-connect-patches-heated.png",
            width = 64,
            height = 64,
            variation_count = 12,
            y = 64,
            scale = 0.5
          }--[[@as data.SpriteSheet]]
        },
        neighbour_connectable =
        {
            connections =
            {
                {location = {position = {-2.5, -3}, direction = defines.direction.north}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {2.5, -3}, direction = defines.direction.north}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},

                {location = {position = {3, -2.5}, direction = defines.direction.east}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {3, 0.5}, direction = defines.direction.east}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-uranium-233-reactor"}},
                {location = {position = {3, -0.5}, direction = defines.direction.east}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-uranium-233-reactor"}},
                {location = {position = {3, 2.5}, direction = defines.direction.east}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                
                {location = {position = {2.5, 3}, direction = defines.direction.south}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {-2.5, 3}, direction = defines.direction.south}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                
                {location = {position = {-3, 2.5}, direction = defines.direction.west}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
                {location = {position = {-3, 0.5}, direction = defines.direction.west}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-uranium-233-reactor"}},
                {location = {position = {-3, -0.5}, direction = defines.direction.west}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-uranium-233-reactor"}},
                {location = {position = {-3, -2.5}, direction = defines.direction.west}, category = "pm-molten-thorium-salt-reactor", neighbour_category = {"pm-molten-thorium-salt-reactor", "pm-uranium-233-reactor"}},
            }
        },
        heat_buffer =
        {
          max_temperature = 2000,
          specific_heat = "10MJ",
          max_transfer = "10GW",
          minimum_glow_temperature = 1000,
          connections =
          {
            {
              position = { -2.5, -2.5 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 2.5, -2.5 },
              direction = defines.direction.north --[[@as int]]
            },
            {
              position = { 2.5, -2.5 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2.5, 0.5 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2.5, -0.5 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2.5, 2.5 },
              direction = defines.direction.east --[[@as int]]
            },
            {
              position = { 2.5, 2.5 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { -2.5, 2.5 },
              direction = defines.direction.south --[[@as int]]
            },
            {
              position = { -2.5, 2.5 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -2.5, 0.5 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -2.5, -0.5 },
              direction = defines.direction.west --[[@as int]]
            },
            {
              position = { -2.5, -2.5 },
              direction = defines.direction.west --[[@as int]]
            }
          },
        },
    },
})