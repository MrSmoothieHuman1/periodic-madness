--for all items of builidngs
local item_sounds = require("__base__.prototypes.item_sounds")

data:extend({

  {
    type = "item",
    name = "pm-stainless-steel-storage-tank",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/stainless-steel-tank.png",
    subgroup = "storage",
    order = "b[fluid]-b[stainless-steel-storage-tank]",
    place_result = "pm-stainless-steel-storage-tank",
    stack_size = 10
  },
  {
    type = "item",
    name = "pm-acid-plant",
    icon = "__periodic-madness__/graphics/icons/buildings/acid-plant.png",
    icon_size = 64,
    subgroup = "pm-chemistry-machine",
    order = "c",
    place_result = "pm-acid-plant",
    stack_size = 75
  },
  {
    type = "item",
    name = "pm-welder",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/welder.png",
    subgroup = "smelting-machine",
    order = "d",
    place_result = "pm-welder",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-water-extractor",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/water-extractor.png",
    subgroup = "pm-water-machine",
    order = "a",
    place_result = "pm-water-extractor",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-dirty-boiler",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/dirty-boiler.png",
    subgroup = "energy",
    order = "b[steam-power]-a[boiler]",
    place_result = "pm-dirty-boiler",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-high-density-transport-belt",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/high-density-transport-belt.png",
    subgroup = "pm-belts",
    order = "e",
    place_result = "pm-high-density-transport-belt",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-high-density-underground-belt",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/high-density-underground-belt.png",
    subgroup = "pm-undergrounds",
    order = "e",
    place_result = "pm-high-density-underground-belt",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-high-density-splitter",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/high-density-splitter.png",
    subgroup = "pm-splitters",
    order = "e",
    place_result = "pm-high-density-splitter",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-vacuum-former-1",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/vacuum-former-1.png",
    subgroup = "production-machine",
    order = "d",
    place_result = "pm-vacuum-former-1",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-washing-plant-1",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/washing-plant-1.png",
    subgroup = "pm-water-machine",
    order = "d",
    place_result = "pm-washing-plant-1",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-burner-crusher",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/burner-crusher.png",
    subgroup = "pm-crushing-machine",
    order = "a",
    place_result = "pm-burner-crusher",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-fractional-distillator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/fractional-distillator.png",
    subgroup = "pm-oil-machine",
    order = "a",
    place_result = "pm-fractional-distillator",
    stack_size = 20,
  },
  {
    type = "item",
    name = "pm-crusher-1",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/crusher-1.png",
    subgroup = "pm-crushing-machine",
    order = "b",
    place_result = "pm-crusher-1",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-crusher-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/crusher-2.png",
    subgroup = "pm-crushing-machine",
    order = "c",
    place_result = "pm-crusher-2",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-atmospheric-condenser",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/atmospheric-condenser.png",
    subgroup = "pm-atmospheric-machine",
    order = "a",
    place_result = "pm-atmospheric-condenser",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-fluid-catalyst-cracker",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/fluid-cracker.png",
    subgroup = "pm-oil-machine",
    order = "d",
    place_result = "pm-fluid-catalyst-cracker",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-evaporator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/evaporator.png",
    subgroup = "pm-water-machine",
    order = "c",
    place_result = "pm-evaporator",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-molten-inator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/molten-inator.png",
    subgroup = "pm-molten-machine",
    order = "a",
    place_result = "pm-molten-inator",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-cold-inator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/cold-inator.png",
    subgroup = "pm-molten-machine",
    order = "b",
    place_result = "pm-cold-inator",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-molten-inator-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/molten-inator-2.png",
    subgroup = "pm-molten-machine",
    order = "c",
    place_result = "pm-molten-inator-2",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-cold-inator-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/cold-inator-2.png",
    subgroup = "pm-molten-machine",
    order = "d",
    place_result = "pm-cold-inator-2",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-molten-inator-3",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/molten-inator-3.png",
    subgroup = "pm-molten-machine",
    order = "e",
    place_result = "pm-molten-inator-3",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-cold-inator-3",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/cold-inator-3.png",
    subgroup = "pm-molten-machine",
    order = "f",
    place_result = "pm-cold-inator-3",
    stack_size = 100
  },
  {
    type = "module",
    name = "pm-circuit-megassembler",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/circuit-megassembler.png",
    category = "pm-circuit-megassembler-module",
    tier = 1,
    effect = {speed = 1, consumption = 1, pollution = 0.75},
    subgroup = "production-machine",
    order = "g",
    place_result = "pm-circuit-megassembler",
    stack_size = 10
  },
  {
    type = "item",
    name = "pm-stainless-steel-pipe",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/stainless-steel-pipe.png",
    subgroup = "energy-pipe-distribution",
    order = "g",
    place_result = "pm-stainless-steel-pipe",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-stainless-steel-pipe-to-ground",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/stainless-steel-pipe-to-ground.png",
    subgroup = "energy-pipe-distribution",
    order = "h",
    place_result = "pm-stainless-steel-pipe-to-ground",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-science-center",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/science-center.png",
    subgroup = "pm-science-machine",
    order = "b",
    place_result = "pm-science-center",
    stack_size = 20,
  },
  {
    type = "item",
    name = "pm-voltatic-charger",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/voltatic-charger.png",
    subgroup = "pm-battery-machine",
    order = "a",
    place_result = "pm-voltatic-charger",
    stack_size = 10,
  },
  {
    type = "item",
    name = "pm-voltatic-discharger",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/voltatic-discharger.png",
    subgroup = "pm-battery-machine",
    order = "b",
    place_result = "pm-voltatic-discharger",
    stack_size = 10,
  },
  {
    type = "item",
    name = "pm-CO2-nullifer",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/CO2-nullifer.png",
    subgroup = "pm-atmospheric-machine",
    order = "b",
    place_result = "pm-CO2-nullifer",
    stack_size = 25,
  },
  {
    type = "item",
    name = "pm-vacuum-former-2",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/vacuum-former-2.png",
    subgroup = "production-machine",
    order = "e",
    place_result = "pm-vacuum-former-2",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-air-filterer",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/air-filterer.png",
    subgroup = "pm-atmospheric-machine",
    order = "c",
    place_result = "pm-air-filterer",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-washing-plant-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/washing-plant-2.png",
    subgroup = "pm-water-machine",
    order = "e",
    place_result = "pm-washing-plant-2",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-greenhouse",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/greenhouse.png",
    subgroup = "pm-atmospheric-machine",
    order = "d",
    place_result = "pm-greenhouse",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-factorian-bacteria-greenhouse",
    icon_size = 160,
    icon = "__periodic-madness__/graphics/icons/buildings/factorian-bacteria-greenhouse.png",
    subgroup = "pm-atmospheric-machine",
    order = "e",
    place_result = "pm-factorian-bacteria-greenhouse",
    stack_size = 40
  },
  {
    type = "item",
    name = "pm-bio-lab",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/bio-lab.png",
    subgroup = "pm-science-machine",
    order = "d",
    place_result = "pm-bio-lab",
    stack_size = 10,
  },
  {
    type = "item",
    name = "pm-stainless-steel-chest",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/stainless-steel-chest.png",
    subgroup = "storage",
    order = "ca",
    place_result = "pm-stainless-steel-chest",
    stack_size = 40 + 10
  },
  {
    type = "item",
    name = "pm-electric-mining-drill-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/electric-mining-drill-2.png",
    subgroup = "extraction-machine",
    order = "b",
    place_result = "pm-electric-mining-drill-2",
    stack_size = 40 + 10
  },
  {
    type = "item",
    name = "pm-electrolysis-plant",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/electrolysis-plant.png",
    subgroup = "pm-chemistry-machine",
    order = "a",
    place_result = "pm-electrolysis-plant",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-crystallizer",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/crystallizer.png",
    subgroup = "pm-chemistry-machine",
    order = "e",
    place_result = "pm-crystallizer",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-solar-panel-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/solar-panel-2.png",
    subgroup = "pm-solar-energy",
    order = "b",
    place_result = "pm-solar-panel-2",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-solar-panel-3",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/solar-panel-3.png",
    subgroup = "pm-solar-energy",
    order = "c",
    place_result = "pm-solar-panel-3",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-cyclotron",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/cyclotron.png",
    subgroup = "pm-chemistry-machine",
    order = "f",
    place_result = "pm-cyclotron",
    stack_size = 121,
  },
  {
    type = "item",
    name = "pm-heat-exchanger-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/heat-exchanger-2.png",
    subgroup = "pm-heat-machines",
    order = "Ab",
    place_result = "pm-heat-exchanger-2",
    stack_size = 100 / 2,
  },
  {
    type = "item",
    name = "pm-burn-inator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/burninator.png",
    subgroup = "pm-oil-machine",
    place_result = "pm-burn-inator",
    stack_size = 100,
  },
  {
    type = "item",
    name = "pm-heat-pipe-1",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/heat-pipe-1.png",
    subgroup = "pm-heat-machines",
    order = "a",
    place_result = "pm-heat-pipe-1",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-polonium-reactor",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/icons/buildings/polonium-reactor.png",
    subgroup = "pm-nuclear-energy",
    order = "a",
    place_result = "pm-polonium-reactor",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-francium-ultracool-centrifugal-kabbalism",
    icon = "__periodic-madness__/graphics/icons/buildings/FUCK.png",
    icon_size = 128,
    subgroup = "production-machine",
    order = "y",
    place_result = "pm-francium-ultracool-centrifugal-kabbalism",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-evaporator-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/evaporator-2.png",
    subgroup = "pm-water-machine",
    order = "c",
    place_result = "pm-evaporator-2",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-electrolysis-plant-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/electrolysis-plant-2.png",
    subgroup = "pm-chemistry-machine",
    order = "b",
    place_result = "pm-electrolysis-plant-2",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-leaching-field",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/leaching-field.png",
    subgroup = "pm-water-machine",
    order = "k",
    place_result = "pm-leaching-field",
    stack_size = 100,
  },
  {
    type = "item",
    name = "pm-battery-charger",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/battery-charger.png",
    subgroup = "pm-battery-machine",
    order = "c",
    place_result = "pm-battery-charger",
    stack_size = 20,
  },
  {
    type = "item",
    name = "pm-battery-discharger",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/battery-discharger.png",
    subgroup = "pm-battery-machine",
    order = "d",
    place_result = "pm-battery-discharger",
    stack_size = 20,
  },
  {
    type = "item",
    name = "pm-stainless-steel-pump",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/stainless-steel-pump.png",
    subgroup = "energy-pipe-distribution",
    order = "b[pipe]-c[pump]",
    place_result = "pm-stainless-steel-pump",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-chemical-plant-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/chemical-plant-2.png",
    subgroup = "pm-chemistry-machine",
    order = "e",
    place_result = "pm-chemical-plant-2",
    stack_size = 75
  },
  {
    type = "item",
    name = "pm-advanced-transport-belt",
    icon_size = 64,
    icon = "__base__/graphics/icons/fast-transport-belt.png",
    subgroup = "pm-belts",
    order = "c",
    place_result = "pm-advanced-transport-belt",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-advanced-underground-belt",
    icon_size = 64,
    icon = "__base__/graphics/icons/fast-underground-belt.png",
    subgroup = "pm-undergrounds",
    order = "c",
    place_result = "pm-advanced-underground-belt",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-advanced-splitter",
    icon_size = 64,
    icon = "__base__/graphics/icons/fast-splitter.png",
    subgroup = "pm-splitters",
    order = "c",
    place_result = "pm-advanced-splitter",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-heat-furnace",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/heat-furnace.png",
    subgroup = "smelting-machine",
    order = "f",
    place_result = "pm-heat-furnace",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-electric-furnace-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/electric-furnace-2.png",
    subgroup = "smelting-machine",
    order = "e",
    place_result = "pm-electric-furnace-2",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-heat-pipe-3",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/heat-pipe-3.png",
    subgroup = "pm-heat-machines",
    order = "c",
    place_result = "pm-heat-pipe-3",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-fluid-turbine",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/fluid-turbine.png",
    subgroup = "energy",
    order = "i",
    place_result = "pm-fluid-turbine",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-concrete-wall",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/concrete-wall.png",
    subgroup = "defensive-structure",
    order = "aa",
    place_result = "pm-concrete-wall",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-bio-wall",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/bio-wall.png",
    subgroup = "defensive-structure",
    order = "ab",
    place_result = "pm-bio-wall",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-mixing-tank-1",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/mixing-tank-1.png",
    subgroup = "pm-water-machine",
    order = "h",
    place_result = "pm-mixing-tank-1",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-mixing-tank-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/mixing-tank-2.png",
    subgroup = "pm-water-machine",
    order = "i",
    place_result = "pm-mixing-tank-2",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-express-inserter",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/express-inserter.png",
    place_result = "pm-express-inserter",
    subgroup = "pm-express-inserters",
    order = "a",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-express-long-handed-inserter",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/express-long-handed-inserter.png",
    place_result = "pm-express-long-handed-inserter",
    subgroup = "pm-express-inserters",
    order = "b",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-express-bulk-inserter",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/express-bulk-inserter.png",
    place_result = "pm-express-bulk-inserter",
    subgroup = "pm-express-inserters",
    order = "c",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-beacon-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/beacon-2.png",
    subgroup = "module",
    order = "b",
    place_result = "pm-beacon-2",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-hub-beacon",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/hub-beacon.png",
    subgroup = "module",
    order = "c",
    place_result = "pm-hub-beacon",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-proximity-beacon",
    icon_size = 64,
    icon = "__base__/graphics/icons/beacon.png",
    subgroup = "module",
    order = "d",
    place_result = "pm-proximity-beacon",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-electric-boiler-1",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/electric-boiler.png",
    subgroup = "energy",
    order = "b[steam-power]-a[boiler]",
    place_result = "pm-electric-boiler-1",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-electric-boiler-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/electric-boiler.png",
    subgroup = "energy",
    order = "b[steam-power]-a[boiler]",
    place_result = "pm-electric-boiler-2",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-cooling-plant",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/cooling-plant.png",
    subgroup = "production-machine",
    order = "f",
    place_result = "pm-cooling-plant",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-RTG",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/RTG.png",
    subgroup = "pm-nuclear-energy",
    order = "b",
    place_result = "pm-RTG",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-washing-plant-3",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/washing-plant-3.png",
    subgroup = "pm-water-machine",
    order = "f",
    place_result = "pm-washing-plant-3",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-roboport-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/roboport-2.png",
    subgroup = "logistic-network",
    order = "c[signal]-b[roboport]",
    place_result = "pm-roboport-2",
    stack_size = 10
  },
  {
    type = "item",
    name = "pm-construction-repeater",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/construction-repeater.png",
    subgroup = "logistic-network",
    order = "c[signal]-c[roboport]",
    place_result = "pm-construction-repeater",
    stack_size = 25
  },
  {
    type = "item",
    name = "pm-logistic-repeater",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/logistic-repeater.png",
    subgroup = "logistic-network",
    order = "c[signal]-d[roboport]",
    place_result = "pm-logistic-repeater",
    stack_size = 25
  },
  {
    type = "item",
    name = "pm-longer-handed-inserter",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/longer-handed-inserter.png",
    subgroup = "inserter",
    order = "da",
    place_result = "pm-longer-handed-inserter",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-coil-heater",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/coil-heater.png",
    subgroup = "pm-coils",
    order = "x",
    place_result = "pm-coil-heater",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-osmium-pipe",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/osmium-pipe.png",
    subgroup = "energy-pipe-distribution",
    order = "i",
    place_result = "pm-osmium-pipe",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-osmium-pipe-to-ground",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/osmium-pipe-to-ground.png",
    subgroup = "energy-pipe-distribution",
    order = "j",
    place_result = "pm-osmium-pipe-to-ground",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-assembling-machine-4",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/assembling-machine-4.png",
    subgroup = "production-machine",
    order = "ca",
    place_result = "pm-assembling-machine-4",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-sideserter",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/sideserter.png",
    place_result = "pm-sideserter",
    subgroup = "pm-sideserters",
    order = "a",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-long-handed-sideserter",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/long-handed-sideserter.png",
    place_result = "pm-long-handed-sideserter",
    subgroup = "pm-sideserters",
    order = "b",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-bulk-sideserter",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/bulk-sideserter.png",
    place_result = "pm-bulk-sideserter",
    subgroup = "pm-sideserters",
    order = "c",
    stack_size = 50
  },
  {
    type = "module",
    name = "pm-circuit-megassembler-MK2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/circuit-megassembler-mk2.png",
    category = "pm-circuit-megassembler-module-MK2",
    tier = 1,
    effect = {speed = 1, consumption = 1, pollution = 0.5},
    subgroup = "production-machine",
    order = "h",
    place_result = "pm-circuit-megassembler-MK2",
    stack_size = 10
  },
  {
    type = "item",
    name = "pm-stone-coke-oven",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/stone-coke-oven.png",
    subgroup = "smelting-machine",
    order = "f",
    place_result = "pm-stone-coke-oven",
    stack_size = 75
  },
  {
    type = "item",
    name = "pm-stone-coke-oven-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/stone-coke-oven-2.png",
    subgroup = "smelting-machine",
    order = "g",
    place_result = "pm-stone-coke-oven-2",
    stack_size = 75
  },
  {
    type = "item",
    name = "pm-stone-coke-oven-3",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/stone-coke-oven-3.png",
    subgroup = "smelting-machine",
    order = "h",
    place_result = "pm-stone-coke-oven-3",
    stack_size = 75
  },
  {
    type = "item",
    name = "pm-electric-coke-oven",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/electric-coke-oven.png",
    subgroup = "smelting-machine",
    order = "i",
    place_result = "pm-electric-coke-oven",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-electric-mining-drill-3",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/electric-mining-drill-3.png",
    subgroup = "extraction-machine",
    order = "ba",
    place_result = "pm-electric-mining-drill-3",
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-electronic-laser-etcher",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/electronic-laser-etcher.png",
    subgroup = "production-machine",
    order = "z",
    place_result = "pm-electronic-laser-etcher",
    stack_size = 25
  },
  {
    type = "item",
    name = "pm-atmospheric-condenser-2",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/atmospheric-condenser-2.png",
    subgroup = "pm-atmospheric-machine",
    order = "aa",
    place_result = "pm-atmospheric-condenser-2",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-mixing-tank-3",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/mixing-tank-3.png",
    subgroup = "pm-water-machine",
    order = "j",
    place_result = "pm-mixing-tank-3",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-fluid-generator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/fluid-generator.png",
    subgroup = "energy",
    order = "h",
    place_result = "pm-fluid-generator",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-tidal-power-plant",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/tidal-power-plant.png",
    subgroup = "energy",
    order = "g",
    place_result = "pm-tidal-power-plant",
    stack_size = 200
  },
  {
    type = "item",
    name = "pm-geothermal-plant",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/tidal-power-plant.png",
    subgroup = "energy",
    order = "j",
    place_result = "pm-geothermal-plant",
    hidden = true,
    hidden_in_factoriopedia = true,
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-geothermal-generator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/tidal-power-plant.png",
    subgroup = "energy",
    order = "j",
    place_result = "pm-geothermal-generator",
    hidden = true,
    hidden_in_factoriopedia = true,
    stack_size = 50
  },
  {
    type = "item",
    name = "pm-blast-furnace",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/blast-furnace.png",
    subgroup = "smelting-machine",
    order = "j",
    place_result = "pm-blast-furnace",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-cryogenic-plant",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/cryogenic-plant.png",
    subgroup = "pm-chemistry-machine",
    order = "i",
    place_result = "pm-cryogenic-plant",
    stack_size = 25
  },
  {
    type = "item",
    name = "pm-advanced-steam-turbine",
    icon = "__periodic-madness__/graphics/icons/buildings/advanced-steam-turbine.png",
    subgroup = "energy",
    order = "f[nuclear-energy]-d[steam-turbine]",
    inventory_move_sound = item_sounds.steam_inventory_move,
    pick_sound = item_sounds.steam_inventory_pickup,
    drop_sound = item_sounds.steam_inventory_move,
    place_result = "pm-advanced-steam-turbine",
    stack_size = 10,
    random_tint_color = item_tints.iron_rust
  },
  {
    type = "item",
    name = "pm-alpha-inator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/alpha-inator.png",
    subgroup = "pm-chemistry-machine",
    order = "g",
    place_result = "pm-alpha-inator",
    stack_size = 20,
  },
  {
    type = "item",
    name = "pm-beta-inator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/beta-inator.png",
    subgroup = "pm-chemistry-machine",
    order = "h",
    place_result = "pm-beta-inator",
    stack_size = 20,
  },
  {
    type = "item",
    name = "pm-liquid-science-plant",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/liquid-science-plant.png",
    subgroup = "pm-science-machine",
    order = "e",
    place_result = "pm-liquid-science-plant",
    stack_size = 20,
  },
  {
    type = "item",
    name = "pm-research-supercluster",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/research-supercluster.png",
    subgroup = "pm-science-machine",
    order = "e",
    place_result = "pm-research-supercluster",
    stack_size = 20,
  },
  {
    type = "item",
    name = "pm-molten-salt-thorium-reactor",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/thorium-salt-reactor.png",
    subgroup = "pm-nuclear-energy",
    order = "d",
    place_result = "pm-molten-salt-thorium-reactor",
    stack_size = 5,
  },
  {
    type = "item",
    name = "pm-uranium-233-reactor",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/uranium-233-reactor.png",
    subgroup = "pm-nuclear-energy",
    order = "e",
    place_result = "pm-uranium-233-reactor",
    stack_size = 5,
  },
  {
    type = "item",
    name = "pm-reverberatory-furnace",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/reverberatory-furnace.png",
    subgroup = "smelting-machine",
    order = "k",
    place_result = "pm-reverberatory-furnace",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-superconductive-substation",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/superconductive-substation.png",
    subgroup = "energy-pipe-distribution",
    order = "a[energy]-da[superconductive-substation]",
    place_result = "pm-superconductive-substation",
    stack_size = 50,
  },
  {
    type = "item",
    name = "pm-lithium-sulfur-accumulator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/reverberatory-furnace.png",
    subgroup = "smelting-machine",
    order = "k",
    place_result = "pm-lithium-sulfur-accumulator",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-selenium-sulfur-accumulator",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/reverberatory-furnace.png",
    subgroup = "smelting-machine",
    order = "k",
    place_result = "pm-selenium-sulfur-accumulator",
    stack_size = 20
  },
  {
    type = "item",
    name = "pm-heat-pipe-4",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/heat-pipe-4.png",
    subgroup = "pm-heat-machines",
    order = "d",
    place_result = "pm-heat-pipe-4",
    stack_size = 100
  },
  {
    type = "item",
    name = "pm-industrial-nuclear-reactor",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/buildings/uranium-233-reactor.png",
    subgroup = "pm-chemistry-machine",
    order = "z",
    place_result = "pm-industrial-nuclear-reactor",
    stack_size = 5,
  },
})

data.raw["item"]["oil-refinery"].subgroup = "pm-oil-machine"
data.raw["item"]["oil-refinery"].order = "b"

data.raw["item"]["chemical-plant"].subgroup = "pm-chemistry-machine"
data.raw["item"]["chemical-plant"].order = "d"
data.raw["item"]["chemical-plant"].stack_size = 75

data.raw["item"]["lab"].subgroup = "pm-science-machine"
data.raw["item"]["lab"].order = "a"

data.raw["item"]["offshore-pump"].subgroup = "pm-water-machine"
data.raw["item"]["offshore-pump"].order = "b"

data.raw["item"]["beacon"].stack_size = 25

data.raw["item"]["fast-transport-belt"].icon = "__periodic-madness__/graphics/icons/buildings/fast-transport-belt.png"
data.raw["item"]["fast-underground-belt"].icon = "__periodic-madness__/graphics/icons/buildings/fast-underground-belt.png"
data.raw["item"]["fast-splitter"].icon = "__periodic-madness__/graphics/icons/buildings/fast-splitter.png"

data.raw["item"]["transport-belt"].subgroup = "pm-belts"
data.raw["item"]["transport-belt"].order = "a"
data.raw["item"]["underground-belt"].subgroup = "pm-undergrounds"
data.raw["item"]["underground-belt"].order = "a"
data.raw["item"]["splitter"].subgroup = "pm-splitters"
data.raw["item"]["splitter"].order = "a"
data.raw["item"]["fast-transport-belt"].subgroup = "pm-belts"
data.raw["item"]["fast-transport-belt"].order = "b"
data.raw["item"]["fast-underground-belt"].subgroup = "pm-undergrounds"
data.raw["item"]["fast-underground-belt"].order = "b"
data.raw["item"]["fast-splitter"].subgroup = "pm-splitters"
data.raw["item"]["fast-splitter"].order = "b"
data.raw["item"]["express-transport-belt"].subgroup = "pm-belts"
data.raw["item"]["express-transport-belt"].order = "d"
data.raw["item"]["express-underground-belt"].subgroup = "pm-undergrounds"
data.raw["item"]["express-underground-belt"].order = "d"
data.raw["item"]["express-splitter"].subgroup = "pm-splitters"
data.raw["item"]["express-splitter"].order = "d"

data.raw["item"]["heat-pipe"].subgroup = "pm-heat-machines"
data.raw["item"]["heat-pipe"].order = "b"
data.raw["recipe"]["heat-pipe"].subgroup = "pm-heat-machines"
data.raw["recipe"]["heat-pipe"].order = "b"

data.raw["item"]["heat-exchanger"].subgroup = "pm-heat-machines"
data.raw["item"]["heat-exchanger"].order = "Aa"
data.raw["recipe"]["heat-exchanger"].subgroup = "pm-heat-machines"
data.raw["recipe"]["heat-exchanger"].order = "Aa"

data.raw["item"]["pipe-to-ground"].stack_size = 100

data.raw["item"]["centrifuge"].subgroup = "pm-chemistry-machine"
data.raw["item"]["centrifuge"].order = "g"

data.raw["item"]["solar-panel"].subgroup = "pm-solar-energy"
data.raw["item"]["solar-panel"].order = "a"

data.raw["item"]["nuclear-reactor"].subgroup = "pm-nuclear-energy"
data.raw["item"]["nuclear-reactor"].order = "c"

data.raw["item"]["accumulator"].subgroup = "pm-battery-machine"
data.raw["item"]["accumulator"].order = "e"