data:extend({
--MARK: No science
 {
    type = "technology",
    name = "pm-laboratory",
    icon_size = 256,
    icon = "__base__/graphics/technology/research-speed.png",
    effects =
    {
      PM.unlock_recipe("lab"),
    },
    prerequisites = {"pm-crushing", "electronics"},
    research_trigger =
    {
      type = "craft-item",
      item = "pm-glass-pane",
      count = 8
    }
  },
  {
    type = "technology",
    name = "pm-crushing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/glass-pane.png",
    effects =
    {
      PM.unlock_recipe("pm-carbon"),
      PM.unlock_recipe("pm-gravel"),
      PM.unlock_recipe("pm-gravel-glass-pane"),
      PM.unlock_recipe("pm-evaporator")
    },
    prerequisites = {},
    research_trigger =
    {
      type = "craft-item",
      item = "pm-burner-crusher",
      count = 1
    }
  },
  {
    type = "technology",
    name = "pm-acidic-water-processing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/acidic-water.png",
    effects =
    {
        PM.unlock_recipe("pm-seawater-sulfide-evaporation"),
        PM.unlock_recipe("pm-seawater-from-sea-salt"),
        PM.unlock_recipe("pm-acidic-water")
    },
    prerequisites = {"automation-science-pack"},
    research_trigger =
    {
      type = "build-entity",
      entity = "pm-evaporator"
    }
  },

--MARK: TM science
  {
    type = "technology",
    name = "pm-brass-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/brass-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-solid-sodium-hydroxide-mixing"),
      PM.unlock_recipe("pm-oxygen-evaporation"),
      PM.unlock_recipe("pm-welder"),
      PM.unlock_recipe("pm-hydrogen-fuel"),
      PM.unlock_recipe("pm-brass-plate"),
      PM.unlock_recipe("pm-brass-cog")
    },
    prerequisites = {"pm-chlorine-processing"},
    unit =
    {
      count = 25,
      ingredients =
      {
        {"automation-science-pack", 1}
      },
      time = 5
    }
  },
  {
    type = "technology",
    name = "pm-byproduct-handling",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/byproduct-handling.png",
    effects =
    {
      PM.unlock_recipe("pm-ferrum-leeching"),
      PM.unlock_recipe("pm-patina-leeching"),
    },
    prerequisites = {"pm-ezekiel-ore-purifying"},
    unit =
    {
      count = 15,
      ingredients =
      {
        {"automation-science-pack", 1},
      },
      time = 10
    }
  },
  {
    type = "technology",
    name = "pm-advanced-transition-metal-refining",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-transition-metal-refining.png",
    effects =
    {
      PM.unlock_recipe("pm-silver-chunks"),
      PM.unlock_recipe("pm-silver-ore"),
      PM.unlock_recipe("pm-silver-plate"),
      PM.unlock_recipe("pm-gold-chunks"),
      PM.unlock_recipe("pm-gold-ore"),
      PM.unlock_recipe("pm-gold-plate"),
    },
    prerequisites = {"pm-mercury-processing", "pm-chlorine-processing"},
    unit =
    {
      count = 30,
      ingredients =
      {
        {"automation-science-pack", 1},
      },
      time = 15
    }
  },
  {
    type = "technology",
    name = "pm-mercury-processing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/liquid-mercury.png",
    effects =
    {
      PM.unlock_recipe("pm-mercury-ore"),
      PM.unlock_recipe("pm-mercury-powdering"),
      PM.unlock_recipe("pm-liquid-mercury"),
      PM.unlock_recipe("pm-mercury-vapour-condensing")
    },
    prerequisites = {"automation", "pm-ezekiel-ore-purifying"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
      },
      time = 15
    }
  },
  {
    type = "technology",
    name = "pm-cleaner-power-generation",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/clean-power-forming.png",
    effects =
    {
      PM.unlock_recipe("boiler")
    },
    prerequisites = {"automation"},
    unit =
    {
      count = 20,
      ingredients =
      {
        {"automation-science-pack", 1}
      },
      time = 10
    }
  },
  {
    type = "technology",
    name = "pm-ezekiel-ore-purifying",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/ezekiel-ore-purifying.png",
    effects =
    {
      PM.unlock_recipe("pm-basic-pig-iron"),
      PM.unlock_recipe("pm-pig-iron-seperation"),
      PM.unlock_recipe("pm-crude-matte-copper"),
      PM.unlock_recipe("pm-ezekiel-matte-copper-leeching"),
      PM.unlock_recipe("pm-nickel-powder"),
      PM.unlock_recipe("pm-nickel-powder-leeching"),
      PM.unlock_recipe("pm-zinc-powder"),
      PM.unlock_recipe("pm-zinc-powder-leeching"),
    },
    prerequisites = {"automation", "pm-acidic-water-processing"},
    unit =
    {
      count = 20,
      ingredients =
      {
        {"automation-science-pack", 1}
      },
      time = 10
    }
  },
  {
    type = "technology",
    name = "pm-voltatic-piles",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/voltatic-piles.png",
    effects =
    {
      PM.unlock_recipe("pm-copper-disc"),
      PM.unlock_recipe("pm-zinc-disc"),
      PM.unlock_recipe("pm-voltatic-pile"),
      PM.unlock_recipe("pm-voltatic-pile-charging"),
      PM.unlock_recipe("pm-voltatic-pile-fixing"),
      PM.unlock_recipe("pm-voltatic-charger"),
      PM.unlock_recipe("pm-voltatic-discharger"),
    },
    prerequisites = {"electronics"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1}
      },
      time = 20
    }
  },
  {
    type = "technology",
    name = "pm-advanced-basic-tubing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-basic-multimetal-items.png",
    effects =
    {
      PM.unlock_recipe("pm-brass-basic-tubing"),
      PM.unlock_recipe("pm-steel-basic-tubing"),
      PM.unlock_recipe("pm-steel-basic-framing"),
      PM.unlock_recipe("pm-steel-panelling"),
      PM.unlock_recipe("pm-brass-basic-framing")
    },
    prerequisites = {"pm-brass-processing", "steel-processing"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1}
      },
      time = 15
    }
  },
  {
    type = "technology",
    name = "pm-chlorine-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/chlorine-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-electrolysis-plant"),
      PM.unlock_recipe("pm-seawater-evaporation"),
      PM.unlock_recipe("pm-seawater-electrolysis"),
      PM.unlock_recipe("pm-solid-sodium-hydroxide-seawater"),
      PM.unlock_recipe("pm-sodium-to-solid-sodium-hydroxide"),
      PM.unlock_recipe("pm-hydrochloric-acid"),
      PM.unlock_recipe("pm-hydrogen-evaporation"),
      PM.unlock_recipe("pm-chlorine-evaporation"),
    },
    prerequisites = {"automation"},
    unit =
    {
      count = 20,
      ingredients =
      {
        {"automation-science-pack", 1}
      },
      time = 15
    }
  },

--MARK: ATM science
  {
    type = "technology",
    name = "pm-water-distillation",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/water-distillation-tech.png",
    effects =
    {
      PM.unlock_recipe("offshore-pump"),
      PM.unlock_recipe("pm-water-electrolysis"),
      PM.unlock_recipe("pm-water-mercury-electrolysis"),
    },
    prerequisites = {"automation-2", "pm-cleaner-power-generation"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1}
      },
      time = 15
    }
  },
  {
    type = "technology",
    name = "pm-wood-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/wood-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-wood-strips"),
      PM.unlock_recipe("pm-basic-basic-wood-growth")
    },
    prerequisites = {"logistic-science-pack"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1}
      },
      time = 15
    }
  },
  {
    type = "technology",
    name = "pm-rubber-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/rubber-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-rubber-resin"),
      PM.unlock_recipe("pm-rubber"),
      PM.unlock_recipe("pm-vulcanised-rubber")
    },
    prerequisites = {"pm-resin-processing"},
    research_trigger =
    {
      type = "craft-fluid",
      fluid = "pm-resin",
      amount = 100
    }
  },
  {
    type = "technology",
    name = "pm-pheonlic-resin-processing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/pheonlic-resin.png",
    effects =
    {
      PM.unlock_recipe("pm-pheonlic-resin")
    },
    prerequisites = {"pm-resin-processing"},
    research_trigger =
    {
      type = "craft-fluid",
      fluid = "pm-resin",
      amount = 100
    }
  },
  {
    type = "technology",
    name = "pm-resin-processing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/resin.png",
    effects =
    {
      PM.unlock_recipe("pm-resin"),
      PM.unlock_recipe("pm-basic-fluid-circuit"),
      PM.unlock_recipe("pm-vacuum-former-1"),
    },
    prerequisites = {"pm-wood-processing", "pm-water-distillation", "pm-tempature-plating"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1}
      },
      time = 25
    }
  },
  {
    type = "technology",
    name = "pm-gold-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/gold-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-gold-wire"),
    },
    prerequisites = {"logistic-science-pack"},
    research_trigger =
    {
      type = "craft-item",
      item = "pm-gold-plate",
      count = 50
    }
  },
  {
    type = "technology",
    name = "pm-fiberoptics",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/optics.png",
    effects =
    {
      PM.unlock_recipe("pm-glass-fibers"),
      PM.unlock_recipe("pm-fiberoptic-cable"),
      PM.unlock_recipe("pm-rubber-air-filter")
    },
    prerequisites = {"lamp", "pm-pheonlic-resin-processing", "pm-gold-processing"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1}
      },
      time = 20
    }
  },
  {
    type = "technology",
    name = "pm-tempature-plating",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/tempature-plating.png",
    effects =
    {
      PM.unlock_recipe("pm-gold-heating-plating"),
      PM.unlock_recipe("pm-copper-heating-plating"),
      PM.unlock_recipe("pm-brass-heating-plating"),
      PM.unlock_recipe("pm-silver-cooling-plating"),
      PM.unlock_recipe("pm-copper-cooling-plating"),
      PM.unlock_recipe("pm-steel-cooling-plating"),
      PM.unlock_recipe("pm-manganese-cooling-plating"),
    },
    prerequisites = {"logistic-science-pack", "pm-gold-processing"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1}
      },
      time = 20
    }
  },
  {
    type = "technology",
    name = "pm-advanced-advanced-transition-metal-pack-unlock",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-advanced-transition-metal-unlock.png",
    effects =
    {
      PM.unlock_recipe("pm-advanced-advanced-transition-metal-science-pack")
    },
    prerequisites = {"pm-advanced-advanced-transition-metal-refining", "logistic-science-pack"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-fluid-circuit",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/fluid-resistant-circuit.png",
    effects =
    {
      PM.unlock_recipe("pm-fluid-breadboard"),
      PM.unlock_recipe("pm-transistors"),
      PM.unlock_recipe("pm-fluid-integrated-circuits"),
      PM.unlock_recipe("pm-fluid-circuit")
    },
    prerequisites = {"pm-rubber-processing", "pm-gold-processing"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1}
      },
      time = 15
    }
  },
  {
    type = "technology",
    name = "pm-advanced-advanced-transition-metal-refining",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-advanced-transition-metal-refining.png",
    effects =
    {
      PM.unlock_recipe("pm-titanium-chunks"),
      PM.unlock_recipe("pm-titanium-oxide"),
      PM.unlock_recipe("pm-titanium-chloride"),
      PM.unlock_recipe("pm-titanium-ore"),
      PM.unlock_recipe("pm-titanium-plate"),
      PM.unlock_recipe("pm-tungsten-chunks"),
      PM.unlock_recipe("pm-wolframite"),
      PM.unlock_recipe("pm-wolframite-washing"),
      PM.unlock_recipe("pm-tungsten-ore"),
      PM.unlock_recipe("pm-tungsten-plate")
    },
    prerequisites = {"pm-advanced-transition-metal-refining", "pm-washing-plant-1", "pm-coke-processing"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-molybdenum-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/molybdenum-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-molybdenum-leeching"),
      PM.unlock_recipe("pm-molybdenite-crushing"),
      PM.unlock_recipe("pm-molybdenum-floating")
    },
    prerequisites = {"pm-washing-plant-1"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-advanced-sand-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-sand-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-sand"),
      PM.unlock_recipe("pm-gravel-crushing"),
      PM.unlock_recipe("pm-glass-pane")
    },
    prerequisites = {"pm-crushing", "automation-2"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-coke-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/coke-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-stone-coke-oven"),
      PM.unlock_recipe("pm-coke"),
      PM.unlock_recipe("pm-wood-strip-coke")
    },
    prerequisites = {"logistic-science-pack"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
      },
      time = 15
    }
  },
  {
    type = "technology",
    name = "pm-tidal-energy",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/tidal-energy.png",
    effects =
    {
       PM.unlock_recipe("pm-tidal-power-plant")
    },
    prerequisites = {"pm-water-distillation", "pm-fluid-circuit", "landfill"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-calcium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/coke-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-calcite"),
        PM.unlock_recipe("pm-calcium-dust"),
        PM.unlock_recipe("pm-calcium-ore"),
        PM.unlock_recipe("pm-acidic-water-to-water")
    },
    prerequisites = {"pm-washing-plant-1"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
      },
      time = 15
    }
  },
  {
    type = "technology",
    name = "pm-stainless-steel-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/stainless-steel-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-stainless-steel-alloy"),
      PM.unlock_recipe("pm-stainless-steel-chest"),
      PM.unlock_recipe("pm-stainless-steel-basic-framing"),
      PM.unlock_recipe("pm-stainless-steel-panelling"),
    },
    prerequisites = {"steel-processing", "pm-molybdenum-processing"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
      },
      time = 30
    }
  },

--MARK: A-ATM science
  {
    type = "technology",
    name = "pm-oil-residual-recipes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/oil-residual-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-oil-residuals-splitting"),
      PM.unlock_recipe("pm-high-sulfur-residuals-filtering"),
      PM.unlock_recipe("pm-low-sulfur-residuals-filtering"),
      PM.unlock_recipe("pm-bitumen-seperation"),
      PM.unlock_recipe("pm-bitumen-to-crude-oil"),
      PM.unlock_recipe("pm-bitumen-creosote")
    },
    prerequisites = {"oil-processing", "pm-calcium-processing"},
    research_trigger =
    {
      type = "craft-fluid",
      fluid = "pm-oil-residuals",
      amount = 75
    }
  },
  {
    type = "technology",
    name = "pm-naptha-recipes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/naptha-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-butane-cracking"),
      PM.unlock_recipe("pm-naptha-steam-cracking"),
    },
    prerequisites = {"oil-processing"},
    research_trigger =
    {
      type = "craft-fluid",
      fluid = "pm-naptha",
      amount = 75
    }
  },
  {
    type = "technology",
    name = "pm-refinery-gases-recipes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/refinery-gases-recipes.png",
    effects =
    {
      PM.unlock_recipe("pm-refinery-gases-refining"),
    },
    prerequisites = {"oil-processing"},
    research_trigger =
    {
      type = "craft-fluid",
      fluid = "pm-refinery-gases",
      amount = 75
    }
  },
  {
    type = "technology",
    name = "pm-fuel-oils-recipes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/fuel-oils-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-catalyst-container"),
      PM.unlock_recipe("pm-cobalt-catalyst"),
      PM.unlock_recipe("pm-fuel-oil-hydrosulfurisation"),
    },
    prerequisites = {"advanced-oil-processing"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-lubricating-oils-recipes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lubricating-oils-processing.png",
    effects =
    {
      PM.unlock_recipe("lubricant"),
      PM.unlock_recipe("pm-solid-lubricant")
    },
    prerequisites = {"advanced-oil-processing"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-diesel-recipes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/diesel-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-diesel-seperation"),
      PM.unlock_recipe("pm-legendary-diesel-to-solid-fuel"),
      PM.unlock_recipe("pm-common-diesel-to-solid-fuel"),
      PM.unlock_recipe("pm-common-diesel-cracking"),
    },
    prerequisites = {"advanced-oil-processing"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-kerosene-recipes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/kerosene-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-catalyst-container"),
      PM.unlock_recipe("pm-cobalt-catalyst"),
      PM.unlock_recipe("pm-kerosene-to-solid-fuel"),
      PM.unlock_recipe("pm-kerosene-hydrosulfurisation")
    },
    prerequisites = {"advanced-oil-processing"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-petrol-recipes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/petrol-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-petrol-to-solid-fuel")
    },
    prerequisites = {"advanced-oil-processing"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-basic-polyethylene-plastic",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/basic-polyethylene-plastic.png",
    effects =
    {
      PM.unlock_recipe("pm-butene-cracking"),
      PM.unlock_recipe("pm-butene-to-butane"),
      PM.unlock_recipe("pm-ethylene-polymerisation"),
      PM.unlock_recipe("pm-polyethylene-plastic")
    },
    prerequisites = {"pm-refinery-gases-recipes", "pm-naptha-recipes", "pm-oil-residual-recipes"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-diesel-fuel-canisters",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/diesel-fuel-canisters.png",
    effects =
    {
      PM.unlock_recipe("pm-empty-fuel-canister"),
      PM.unlock_recipe("pm-diesel-fuel-canister")
    },
    prerequisites = {"pm-basic-polyethylene-plastic", "pm-diesel-recipes"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-kerosene-fuel-canisters",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/kerosene-fuel-canisters.png",
    effects =
    {
      PM.unlock_recipe("pm-empty-fuel-canister"),
      PM.unlock_recipe("pm-kerosene-fuel-canister")
    },
    prerequisites = {"pm-basic-polyethylene-plastic", "pm-kerosene-recipes"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-petrol-fuel-canisters",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/petrol-fuel-canisters.png",
    effects =
    {
      PM.unlock_recipe("pm-empty-fuel-canister"),
      PM.unlock_recipe("pm-petrol-fuel-canister")
    },
    prerequisites = {"pm-basic-polyethylene-plastic", "pm-petrol-recipes"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-oil-cracking-and-reforming",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/oil-fraction-cracking.png",
    effects =
    {
      PM.unlock_recipe("pm-fluid-catalyst-cracker"),
      PM.unlock_recipe("pm-oil-residual-cracking"),
      PM.unlock_recipe("pm-fuel-oils-cracking"),
      PM.unlock_recipe("pm-lubricating-oils-cracking"),
      PM.unlock_recipe("pm-diesel-cracking"),
      PM.unlock_recipe("pm-kerosene-cracking"),
      PM.unlock_recipe("pm-naptha-cracking"),
      PM.unlock_recipe("pm-petrol-cracking"),
      PM.unlock_recipe("pm-petrol-reforming"),
      PM.unlock_recipe("pm-naptha-reforming"),
      PM.unlock_recipe("pm-kerosene-reforming"),
      PM.unlock_recipe("pm-diesel-reforming"),
      PM.unlock_recipe("pm-lubricating-oils-reforming"),
      PM.unlock_recipe("pm-fuel-oils-reforming"),
      PM.unlock_recipe("pm-oil-residuals-reforming"),
    },
    prerequisites = {"pm-oil-residual-recipes", "pm-fuel-oils-recipes", "pm-lubricating-oils-recipes", "pm-diesel-recipes", "pm-kerosene-recipes", "pm-naptha-recipes", "pm-petrol-recipes", "pm-refinery-gases-recipes"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-vanadium-oxide-redox-batteries",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/vanadium-oxide-battery.png",
    effects =
    {
      PM.unlock_recipe("pm-vanadium-oxide"),
      PM.unlock_recipe("pm-battery-casing"),
      PM.unlock_recipe("pm-copper-disk-anodization"),
      PM.unlock_recipe("pm-zinc-disk-cathodization"),
      PM.unlock_recipe("pm-vanadium-oxide-positive-solution"),
      PM.unlock_recipe("pm-vanadium-oxide-negative-solution"),
      PM.unlock_recipe("pm-vanadium-redox-battery")
    },
    prerequisites = {"pm-vanadium-processing"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-tin-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/tin-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-tin-leeching"),
      PM.unlock_recipe("pm-tin-chunks"),
      PM.unlock_recipe("pm-tin-chunk-leeching"),
      PM.unlock_recipe("pm-tin-ore"),
      PM.unlock_recipe("pm-tin-plate")
    },
    prerequisites = {"pm-advanced-advanced-transition-metal-pack-unlock"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-copper-tin-solder",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/solder.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-solder"),
      PM.unlock_recipe("pm-solder-plate-cooling"),
      PM.unlock_recipe("pm-solder-wire"),
      PM.unlock_recipe("pm-solder-case"),
      PM.unlock_recipe("pm-solder"),
    },
    prerequisites = {"pm-tin-processing", "pm-platinum-processing"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-tempature-inators",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/temperature-inators.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-inator"),
      PM.unlock_recipe("pm-cold-inator"),
      PM.unlock_recipe("pm-molten-iron"),
      PM.unlock_recipe("pm-molten-copper"),
      PM.unlock_recipe("pm-molten-nickel"),
      PM.unlock_recipe("pm-molten-zinc"),
      PM.unlock_recipe("pm-molten-manganese"),
      PM.unlock_recipe("pm-molten-gold"),
      PM.unlock_recipe("pm-molten-silver"),
      PM.unlock_recipe("pm-molten-tin"),
      PM.unlock_recipe("pm-molten-titanium"),
      PM.unlock_recipe("pm-molten-tungsten"),
      PM.unlock_recipe("pm-molten-aluminium"),
      PM.unlock_recipe("pm-molten-palladium"),
      PM.unlock_recipe("pm-iron-plate-cooling"),
      PM.unlock_recipe("pm-copper-plate-cooling"),
      PM.unlock_recipe("pm-nickel-plate-cooling"),
      PM.unlock_recipe("pm-zinc-plate-cooling"),
      PM.unlock_recipe("pm-manganese-plate-cooling"),
      PM.unlock_recipe("pm-gold-plate-cooling"),
      PM.unlock_recipe("pm-silver-plate-cooling"),
      PM.unlock_recipe("pm-tin-plate-cooling"),
      PM.unlock_recipe("pm-titanium-plate-cooling"),
      PM.unlock_recipe("pm-tungsten-plate-cooling"),
      PM.unlock_recipe("pm-aluminium-plate-cooling"),
      PM.unlock_recipe("pm-palladium-plate-cooling"),
      PM.unlock_recipe("pm-solid-mercury"),
      PM.unlock_recipe("pm-mercury-melting")
    },
    prerequisites = {"pm-zirconium-processing"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-atmospheric-condensation",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/atmospheric-condensation.png",
    effects =
    {
      PM.unlock_recipe("pm-atmospheric-condenser"),
      PM.unlock_recipe("pm-atmosphere"),
      PM.unlock_recipe("pm-oxygen-gas"),
      PM.unlock_recipe("pm-nitrogen-gas"),
      PM.unlock_recipe("pm-chlorine"),
      PM.unlock_recipe("pm-carbon-dioxide-gas"),
      PM.unlock_recipe("pm-trace-gas"),
      PM.unlock_recipe("pm-oxygen-air-filter"),
      PM.unlock_recipe("pm-nitrogen-air-filter"),
      PM.unlock_recipe("pm-chlorine-air-filter"),
      PM.unlock_recipe("pm-carbon-dioxide-air-filter"),
      PM.unlock_recipe("pm-trace-gas-air-filter"),
      PM.unlock_recipe("pm-oxygen-atmospheric-voiding"),
      PM.unlock_recipe("pm-nitrogen-atmospheric-voiding"),
      PM.unlock_recipe("pm-chlorine-atmospheric-voiding"),
      PM.unlock_recipe("pm-carbon-dioxide-atmospheric-voiding"),
      PM.unlock_recipe("pm-trace-gas-atmospheric-voiding"),
    },
    prerequisites = {"advanced-circuit"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-multimetal-multiproperty",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/multimetal-multiproperty-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-tungsten-heavyweight-panelling"),
      PM.unlock_recipe("pm-chrominum-heavyweight-panelling"),
      PM.unlock_recipe("pm-titanium-lightweight-panelling"),
      PM.unlock_recipe("pm-tin-lightweight-panelling"),
      PM.unlock_recipe("pm-aluminium-lightweight-panelling"),
      PM.unlock_recipe("pm-titanium-lightweight-framing"),
      PM.unlock_recipe("pm-tin-lightweight-framing"),
      PM.unlock_recipe("pm-aluminium-lightweight-framing"),
      PM.unlock_recipe("pm-tungsten-heavyweight-framing"),
      PM.unlock_recipe("pm-chrominum-heavyweight-framing"),
      PM.unlock_recipe("pm-stainless-steel-corrosion-tubing"),
      PM.unlock_recipe("pm-gold-corrosion-tubing"),
      PM.unlock_recipe("pm-silver-corrosion-tubing"),
      PM.unlock_recipe("pm-brass-corrosion-tubing"),
    },
    prerequisites = {"pm-advanced-advanced-transition-metal-pack-unlock", "pm-stainless-steel-processing"},
    unit =
    {
      count = 125,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-research-center",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/science-center-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-science-center")
    },
    prerequisites = {"advanced-circuit"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-washing-plant-1",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/washing-plant-1-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-washing-plant-1")
    },
    prerequisites = {"pm-fluid-circuit"},
    unit =
    {
      count = 50,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-washing-plant-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/washing-plant-2-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-washing-plant-2"),
    },
    prerequisites = {"advanced-circuit"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-chrominum-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/chromium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-chromite"),
      PM.unlock_recipe("pm-ferrochromium"),
      PM.unlock_recipe("pm-chromium-ore"),
      PM.unlock_recipe("pm-chromic-acid")
    },
    prerequisites = {"pm-oil-residual-recipes", "pm-tempature-inators"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-chromic-acid-leeching",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/chromic-acid-leeching.png",
    effects =
    {
      PM.unlock_recipe("pm-chromic-pig-iron-seperation"),
      PM.unlock_recipe("pm-chromic-matte-copper-leeching"),
      PM.unlock_recipe("pm-chromic-nickel-powder-leeching"),
      PM.unlock_recipe("pm-chromic-zinc-powder-leeching"),
      PM.unlock_recipe("pm-chromic-transition-manganese-leeching"),
      PM.unlock_recipe("pm-chromic-transition-aluminium-leeching"),
      PM.unlock_recipe("pm-chromic-gold-leeching"),
      PM.unlock_recipe("pm-chromic-silver-leeching"),
      PM.unlock_recipe("pm-chromic-cinnabar-processing"),
      PM.unlock_recipe("pm-chromic-tin-leeching"),
      PM.unlock_recipe("pm-chromic-titanium-leeching"),
      PM.unlock_recipe("pm-chromic-tungsten-leeching"),
      PM.unlock_recipe("pm-chromic-molybdenum-leeching"),
      PM.unlock_recipe("pm-chromic-chrominum-leeching"),
    },
    prerequisites = {"pm-chrominum-processing"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-palladium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/palladium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-nickel-chunk-frothing"),
      PM.unlock_recipe("pm-palladium-nickel-froth-seperation"),
      PM.unlock_recipe("pm-nickel-tailings-looping"),
      PM.unlock_recipe("pm-palladium-plate"),
      PM.unlock_recipe("pm-catalyst-container"),
      PM.unlock_recipe("pm-palladium-catalyst"),
    },
    prerequisites = {"pm-diesel-recipes"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-vanadium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/vanadium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-magnetite-forming"),
      PM.unlock_recipe("pm-ferrovanadium"),
      PM.unlock_recipe("pm-vanadate-solution"),
      PM.unlock_recipe("pm-vanadium-ore")
    },
    prerequisites = {"pm-oil-residual-recipes"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-vacuum-former-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/vacuum-former-2-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-vacuum-former-2")
    },
    prerequisites = {"pm-trace-gas-refining", "pm-chemical-resin"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-glass-melting",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/glass-melting.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-glass"),
      PM.unlock_recipe("pm-glass-cooling")
    },
    prerequisites = {"pm-tempature-inators"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-post-transition-metal-pack-unlock",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/post-transition-metal-unlock.png",
    effects =
    {
      PM.unlock_recipe("pm-post-transition-metal-science-pack")
    },
    prerequisites = {"pm-research-center", "pm-crystallisation", "pm-lead-processing"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-advanced-mining-drill-1",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/mining-drill-1.png",
    effects =
    {
      PM.unlock_recipe("pm-electric-mining-drill-2")
    },
    prerequisites = {"pm-post-transition-metal-pack-unlock", "electric-mining-drill"},
    unit =
    {
      count = 225,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-crystallisation",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/crystallisation-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-cooling-plant"),
      PM.unlock_recipe("pm-ethylene-glycol"),
      PM.unlock_recipe("pm-coolant"),
      PM.unlock_recipe("pm-hot-coolant-cooling"),
      PM.unlock_recipe("pm-crystallizer"),
      PM.unlock_recipe("pm-bismuth-leeching"),
      PM.unlock_recipe("pm-bismite"),
      PM.unlock_recipe("pm-fluxed-bismite"),
      PM.unlock_recipe("pm-bismuth-ore"),
      PM.unlock_recipe("pm-lorandite"),
      PM.unlock_recipe("pm-thallium-mixing"),
      PM.unlock_recipe("pm-thallium-sulfate-electrolysis"),
      PM.unlock_recipe("pm-thallium-plate"),
      PM.unlock_recipe("pm-bauxite-mixing"),
      PM.unlock_recipe("pm-sodium-sodium-hydroxide"),
      PM.unlock_recipe("pm-gallium-liqour"),
      PM.unlock_recipe("pm-ion-exchange-beads"),
      PM.unlock_recipe("pm-gallium-filtering"),
    },
    prerequisites = {"advanced-circuit"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-zirconium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/zirconium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-zirconium-sand"),
      PM.unlock_recipe("pm-zircon"),
      PM.unlock_recipe("pm-zirconia"),
      PM.unlock_recipe("pm-sand-creosote"),
      PM.unlock_recipe("pm-crucible"),
    },
    prerequisites = {"pm-advanced-advanced-transition-metal-pack-unlock"},
    unit =
    {
      count = 125,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-platinum-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/platinum-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-nickel-chunk-frothing"),
      PM.unlock_recipe("pm-nickel-tailings-looping"),
      PM.unlock_recipe("pm-platinum-nickel-froth-seperation"),
      PM.unlock_recipe("pm-platinum-powder-seperation"),
      PM.unlock_recipe("pm-platinum-plate"),
      PM.unlock_recipe("pm-water-platinum-electrolysis"),
      PM.unlock_recipe("pm-better-air-filter"),
      PM.unlock_recipe("pm-molten-platinum"),
      PM.unlock_recipe("pm-platinum-plate-cooling")
    },
    prerequisites = {"pm-tempature-inators"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 30
    },
  },
  {
    type = "technology",
    name = "pm-cobalt-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/cobalt-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-copper-chunk-frothing"),
      PM.unlock_recipe("pm-copper-froth-seperation"),
      PM.unlock_recipe("pm-cobalt-blue-seperation"),
      PM.unlock_recipe("pm-copper-tailings-looping"),
      PM.unlock_recipe("pm-cobaltite-washing"),
      PM.unlock_recipe("pm-cobalt-plate"),
      PM.unlock_recipe("pm-molten-cobalt"),
      PM.unlock_recipe("pm-cobalt-plate-cooling")
    },
    prerequisites = {"pm-advanced-advanced-transition-metal-pack-unlock", "pm-tempature-inators", "pm-waste-water-byproduct-handling"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 30
    },
  },
  {
    type = "technology",
    name = "pm-burn-inators",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/burn-inator.png",
    effects =
    {
      PM.unlock_recipe("pm-burn-inator")
    },
    prerequisites = {"pm-oil-cracking-and-reforming", "pm-tempature-inators"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 45
    },
  },
  {
    type = "technology",
    name = "pm-basic-battery-charging",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/battery-charging.png",
    effects =
    {
      PM.unlock_recipe("pm-battery-charger"),
      PM.unlock_recipe("pm-battery-discharger"),
      PM.unlock_recipe("pm-charged-vanadium-redox-battery"),
      PM.unlock_recipe("pm-vanadium-redox-battery-fixing")
    },
    prerequisites = {"pm-voltatic-piles", "advanced-circuit", "pm-vanadium-oxide-redox-batteries"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-vanadium-chromium-alloying",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/vanadium-chromium-alloying.png",
    effects =
    {
      PM.unlock_recipe("pm-vanadium-oxide"),
      PM.unlock_recipe("pm-better-steel-plate"),
      PM.unlock_recipe("pm-better-stainless-steel-alloy"),
      PM.unlock_recipe("pm-kasethal-plate"),
      PM.unlock_recipe("pm-kasethal-heating-plating")
    },
    prerequisites = {"pm-vanadium-processing", "pm-chrominum-processing", "pm-aluminium-processing"},
    unit =
    {
      count = 125,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-fluid-burning-energy",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/fluid-turbine.png",
    effects =
    {
      PM.unlock_recipe("pm-petrol-to-burning-oil"),
      PM.unlock_recipe("pm-naptha-to-burning-oil"),
      PM.unlock_recipe("pm-kerosene-to-burning-oil"),
      PM.unlock_recipe("pm-diesel-to-burning-oil"),
      PM.unlock_recipe("pm-fluid-turbine"),
      PM.unlock_recipe("pm-fluid-generator"),
      PM.unlock_recipe("pm-heat-pipe-1"),
      PM.unlock_recipe("heat-exchanger"),
      PM.unlock_recipe("steam-turbine")
    },
    prerequisites = {"engine"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-mixing-material-processing-1",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/mixing-material-processing-1.png",
    effects =
    {
      PM.unlock_recipe("pm-mixing-tank-1"),
      PM.unlock_recipe("pm-calcium-ore-voiding")
    },
    prerequisites = {"pm-advanced-advanced-transition-metal-pack-unlock", "pm-stainless-steel-processing"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-waste-water-byproduct-handling",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/waste-water-byproduct-handling.png",
    effects =
    {
      PM.unlock_recipe("pm-sodium-hydroxide"),
      PM.unlock_recipe("pm-carbon-to-carbon-dioxide"),
      PM.unlock_recipe("pm-ferrous-waste-water"),
      PM.unlock_recipe("pm-cupric-waste-water"),
      PM.unlock_recipe("pm-sulfuric-waste-water"),
      PM.unlock_recipe("pm-ferrous-waste-seperation"),
      PM.unlock_recipe("pm-cupric-waste-seperation"),
      PM.unlock_recipe("pm-sulfuric-waste-seperation"),
      PM.unlock_recipe("pm-ferrous-waste-looping"),
      PM.unlock_recipe("pm-cupric-waste-looping"),
      PM.unlock_recipe("pm-sulfuric-waste-looping")
    },
    prerequisites = {"pm-mixing-material-processing-1", "pm-byproduct-handling"},
    unit =
    {
      count = 125,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-aluminium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/aluminium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-sodium-hydroxide"),
      PM.unlock_recipe("pm-transition-aluminium-leeching"),
      PM.unlock_recipe("pm-bauxite-powder"),
      PM.unlock_recipe("pm-aluminium-hydroxide-slurry"),
      PM.unlock_recipe("pm-aluminium-ore"),
      PM.unlock_recipe("pm-aluminium-plate"),
    },
    prerequisites = {"pm-mixing-material-processing-1"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-ammonium-chloride-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/ammonium-chloride-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-ammonium-chloride-seperation"),
      PM.unlock_recipe("pm-ammonium-chloride"),
    },
    prerequisites = {"pm-platinum-processing"},
    research_trigger =
    {
      type = "craft-item",
      item = "pm-ammonium-chloride",
      count = 10
    }
  },
  {
    type = "technology",
    name = "pm-heating-coils",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/heating-coils.png",
    effects =
    {
      PM.unlock_recipe("pm-aluminium-heating-coil"),
      PM.unlock_recipe("pm-tungsten-heating-coil"),
      PM.unlock_recipe("pm-molybdenum-heating-coil"),
      PM.unlock_recipe("pm-gold-heating-coil")
    },
    prerequisites = {"advanced-material-processing-2"},
    research_trigger =
    {
      type = "craft-item",
      item = "electric-furnace",
      count = 5
    }
  },
  {
    type = "technology",
    name = "pm-electric-boiler",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/electric-boiler.png",
    effects =
    {
      PM.unlock_recipe("pm-electric-boiler-1")
    },
    prerequisites = {"electric-engine"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-syngas-processing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/syngas.png",
    effects =
    {
      PM.unlock_recipe("pm-syngas"),
      PM.unlock_recipe("pm-syngas-seperation")
    },
    prerequisites = {"pm-oil-residual-recipes"},
    research_trigger =
    {
      type = "craft-fluid",
      fluid = "pm-syngas",
      amount = 20
    }
  },
  {
    type = "technology",
    name = "pm-cadnium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/cadmium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-zinc-chunk-seperation"),
      PM.unlock_recipe("pm-zinc-tailings-condensing"),
      PM.unlock_recipe("pm-cadnium-ore"),
      PM.unlock_recipe("pm-cadnium-plate"),
      PM.unlock_recipe("pm-molten-cadnium"),
      PM.unlock_recipe("pm-cadnium-plate-cooling"),
    },
    prerequisites = {"pm-advanced-advanced-transition-metal-pack-unlock"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 30,
    }
  },
  {
    type = "technology",
    name = "pm-lead-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lead-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-lead-chunks"),
      PM.unlock_recipe("pm-lead-powder"),
      PM.unlock_recipe("pm-lead-froth"),
      PM.unlock_recipe("pm-impure-lead"),
      PM.unlock_recipe("pm-lead-ore"),
      PM.unlock_recipe("pm-lead-plate"),
      PM.unlock_recipe("pm-lead-waste-water"),
      PM.unlock_recipe("pm-lead-waste-looping")
    },
    prerequisites = {"pm-research-center"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-phosphor-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/phosphorus-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-phosphate-rock"),
      PM.unlock_recipe("pm-phosphor-vapour"),
      PM.unlock_recipe("pm-phosphoric-acid"),
      PM.unlock_recipe("pm-phosphoric-acid-filtering"),
      PM.unlock_recipe("pm-white-to-red-phosphorus")
    },
    prerequisites = {"pm-research-center"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-advanced-coke-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-coke-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-stone-coke-oven-2"),
      PM.unlock_recipe("pm-advanced-coke"),
      PM.unlock_recipe("pm-coal-tar-seperation")
    },
    prerequisites = {"pm-multimetal-multiproperty"},
    unit =
    {
      count = 100,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-naptha-fuel-canisters",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/naptha-fuel-canisters.png",
    effects =
    {
      PM.unlock_recipe("pm-empty-fuel-canister"),
      PM.unlock_recipe("pm-naptha-fuel-canister")
    },
    prerequisites = {"advanced-oil-processing"},
    unit =
    {
      count = 75,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 30
    }
  },
{
    type = "technology",
    name = "pm-nitric-acid-processing",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/nitric-acid.png",
    effects =
    {
        PM.unlock_recipe("pm-nitric-oxide"),
        PM.unlock_recipe("pm-nitric-acid"),
    },
    prerequisites = {"pm-ammonium-chloride-processing"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-geothermal-energy",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-geothermal-drilling-fluid"),
        PM.unlock_recipe("pm-geothermal-bore-mk1"),
        PM.unlock_recipe("pm-geothermal-plant")
    },
    prerequisites = {"electric-engine"},
    hidden = true,
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
      },
      time = 45
    }
  },


--MARK: PTM science
{
    type = "technology",
    name = "pm-circuit-megassembler",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/circuit-megassembler.png",
    effects =
    {
      PM.unlock_recipe("pm-circuit-megassembler"),
    },
    prerequisites = {"lubricant"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 80,
    }
  },
  {
    type = "technology",
    name = "pm-tempature-inators-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/temperature-inators-2.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-inator-2"),
      PM.unlock_recipe("pm-cold-inator-2"),
      PM.unlock_recipe("pm-molten-lead"),
      PM.unlock_recipe("pm-molten-indium"),
      PM.unlock_recipe("pm-molten-thallium"),
      PM.unlock_recipe("pm-lead-plate-cooling"),
      PM.unlock_recipe("pm-indium-plate-cooling"),
      PM.unlock_recipe("pm-thallium-plate-cooling"),
    },
    prerequisites = {"pm-tempature-framing", "pm-tempature-inators"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-tempature-framing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/tempature-framing.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-framing"),
      PM.unlock_recipe("pm-cooling-framing")
    },
    prerequisites = {"pm-indium-processing"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-indium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/indium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-indium-filtering"),
      PM.unlock_recipe("pm-indium-electrolysis"),
      PM.unlock_recipe("pm-indium-plate"),
    },
    prerequisites = {"pm-post-transition-metal-pack-unlock"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 45,
    }
  },
  {
    type = "technology",
    name = "pm-solar-energy-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/solar-energy-2.png",
    effects =
    {
      PM.unlock_recipe("pm-solar-panel-2"),
    },
    prerequisites = {"processing-unit", "solar-energy"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60,
    }
  },
  {
    type = "technology",
    name = "pm-solar-panel-equipment-2",
    icon_size = 256,
    icons = util.technology_icon_constant_equipment(
    "__periodic-madness__/graphics/technology/solar-panel-equipment-2.png"),
    prerequisites = {"solar-panel-equipment", "processing-unit"},
    effects =
    {
      PM.unlock_recipe("pm-solar-panel-equipment-2")
    },
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 45
    },
  },
  {
    type = "technology",
    name = "pm-radiation-resistant-multimetals",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/radiation-resistant-multimetals.png",
    effects =
    {
      PM.unlock_recipe("pm-lead-radiation-resistant-tubing"),
      PM.unlock_recipe("pm-lead-radiation-resistant-panelling")
    },
    prerequisites = {"pm-post-transition-metal-pack-unlock"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-polonium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/polonium-processing.png",
    effects =
    {
      PM.unlock_recipe("heat-pipe"),
      PM.unlock_recipe("pm-heat-exchanger-2"),
      PM.unlock_recipe("pm-proton-beam"),
      PM.unlock_recipe("pm-cyclotron"),
      PM.unlock_recipe("pm-bismuth-210"),
      PM.unlock_recipe("pm-polonium-210"),
      PM.unlock_recipe("pm-polonium-reactor"),
      PM.unlock_recipe("pm-empty-reactor-cell"),
      PM.unlock_recipe("pm-polonium-fuel-cell"),
      PM.unlock_recipe("pm-polonium-cell-reprocessing"),
    },
    prerequisites = {"pm-decay-inators", "pm-fluid-burning-energy"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-evaporator-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/evaporator-2.png",
    effects =
    {
      PM.unlock_recipe("pm-evaporator-2")
    },
    prerequisites = {"chemical-science-pack"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-electrolysis-plant-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/electrolysis-plant-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-electrolysis-plant-2")
    },
    prerequisites = {"processing-unit"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-metalloid-pack-unlock",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/metalloid-unlock.png",
    effects =
    {
      PM.unlock_recipe("pm-metalloid-science-pack")
    },
    prerequisites = {"pm-boron-processing", "pm-tellurium-processing", "pm-arsenic-antimony-processing", "pm-silicon-processing", "pm-germanium-processing"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-boron-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/boron-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-sassolite"),
      PM.unlock_recipe("pm-diluted-boric-acid"),
      PM.unlock_recipe("pm-ethylolamine"),
      PM.unlock_recipe("pm-boron"),
      PM.unlock_recipe("pm-borax"),
      PM.unlock_recipe("pm-boric-oxide"),
    },
    prerequisites = {"pm-indium-processing"},
    unit =
    {
      count = 325,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-tellurium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/tellurium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-copper-sludge"),
      PM.unlock_recipe("pm-sodium-tellurite"),
      PM.unlock_recipe("pm-sodium-bicarbonate-tellurite"),
      PM.unlock_recipe("pm-tellurium-oxide"),
      PM.unlock_recipe("pm-tellurium-oxide-seperation"),
      PM.unlock_recipe("pm-tellurium-plate")
    },
    prerequisites = {"pm-post-transition-metal-pack-unlock"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-arsenic-antimony-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/arsenic-antimony-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-arsenopyrite"),
      PM.unlock_recipe("pm-arsenopyrite-seperation"),
      PM.unlock_recipe("pm-impure-arsenic"),
      PM.unlock_recipe("pm-arsenic-oxide"),
      PM.unlock_recipe("pm-arsine"),
      PM.unlock_recipe("pm-arsenic-ore"),
      PM.unlock_recipe("pm-better-brass-plate"),
      PM.unlock_recipe("pm-crude-antimony-sulfide"),
      PM.unlock_recipe("pm-stibnite"),
      PM.unlock_recipe("pm-antimony-sulfide"),
      PM.unlock_recipe("pm-antimony-ore"),
    },
    prerequisites = {"pm-post-transition-metal-pack-unlock"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-germanium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/germanium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-germanium-ore-concentrate"),
      PM.unlock_recipe("pm-germanium-sulfide"),
      PM.unlock_recipe("pm-germanium-oxide"),
      PM.unlock_recipe("pm-germanium-tetrachloride"),
      PM.unlock_recipe("pm-germanium-ore")
    },
    prerequisites = {"pm-post-transition-metal-pack-unlock"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-silicon-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/silicon-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-quartzite-leeching"),
      PM.unlock_recipe("pm-ferrosilicon"),
      PM.unlock_recipe("pm-low-quality-quartzite-seperation"),
      PM.unlock_recipe("pm-trichlorosilane"),
      PM.unlock_recipe("pm-silicon-tetrachloride-handling"),
      PM.unlock_recipe("pm-silane"),
      PM.unlock_recipe("pm-industrial-grade-silicon-ore"),
      PM.unlock_recipe("pm-low-quality-polysilicon"),
      PM.unlock_recipe("pm-medium-quality-polysilicon"),
      PM.unlock_recipe("pm-high-quality-polysilicon"),
      PM.unlock_recipe("pm-polysilicon-rod"),
      PM.unlock_recipe("pm-silicon-based-magnesium-ore")
    },
    prerequisites = {"pm-post-transition-metal-pack-unlock"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
      },
      time = 60
    }
  },
   {
    type = "technology",
    name = "pm-gemstone-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/gemstone-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-gem-sorting"),
      PM.unlock_recipe("pm-ruby-dust"),
      PM.unlock_recipe("pm-citrine-dust"),
      PM.unlock_recipe("pm-emerald-dust"),
      PM.unlock_recipe("pm-sapphire-dust"),
      PM.unlock_recipe("pm-lapis-lazuli-dust"),
      PM.unlock_recipe("pm-garnet-dust"),
      PM.unlock_recipe("pm-ruby-leeching"),
      PM.unlock_recipe("pm-citrine-leeching"),
      PM.unlock_recipe("pm-emerald-leeching"),
      PM.unlock_recipe("pm-sapphire-leeching"),
      PM.unlock_recipe("pm-lapis-lazuli-leeching"),
      PM.unlock_recipe("pm-garnet-leeching"),
      PM.unlock_recipe("pm-ruby-voiding"),
      PM.unlock_recipe("pm-citrine-voiding"),
      PM.unlock_recipe("pm-emerald-voiding"),
      PM.unlock_recipe("pm-sapphire-voiding"),
      PM.unlock_recipe("pm-lapis-lazuli-voiding"),
      PM.unlock_recipe("pm-garnet-voiding"),
    },
    prerequisites = {"pm-post-transition-metal-pack-unlock"},
    unit =
      {
        count = 250,
        ingredients =
        {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
        },
        time = 45,
      }
  },
  {
    type = "technology",
    name = "pm-concrete-walls",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/concrete-wall.png",
    effects =
    {
      PM.unlock_recipe("pm-concrete-wall"),
    },
    prerequisites = {"pm-tempature-inators-2"},
    unit =
    {
      count = 225,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-mixing-material-processing-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/mixing-material-processing-2.png",
    effects =
    {
      PM.unlock_recipe("pm-mixing-tank-2")
    },
    prerequisites = {"pm-mixing-material-processing-1", "processing-unit"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-express-inserters",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/express-inserters.png",
    effects =
    {
      PM.unlock_recipe("pm-express-inserter"),
      PM.unlock_recipe("pm-express-long-handed-inserter"),
      PM.unlock_recipe("pm-express-bulk-inserter"),
    },
    prerequisites = {"processing-unit", "bulk-inserter"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-kasethal-heating-coils",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/kanthal-heating-coils.png",
    effects =
    {
      PM.unlock_recipe("pm-kasethal-heating-coil"),
    },
    prerequisites = {"pm-heating-coils", "pm-vanadium-chromium-alloying", "pm-post-transition-metal-pack-unlock"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-longer-handed-inserter",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/longer-handed-inserter.png",
    effects =
    {
      PM.unlock_recipe("pm-longer-handed-inserter")
    },
    prerequisites = {"lubricant"},
    unit =
    {
      count = 275,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-advanced-coke-processing-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-coke-processing-2.png",
    effects =
    {
      PM.unlock_recipe("pm-stone-coke-oven-3"),
      PM.unlock_recipe("pm-electric-coke-oven"),
      PM.unlock_recipe("pm-advanced-advanced-coke"),
      PM.unlock_recipe("pm-coal-gas-seperation")
    },
    prerequisites = {"advanced-material-processing-2", "pm-tempature-framing", "pm-advanced-coke-processing"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-geothermal-bore-MK2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/geothermal-bore-mk2.png",
    effects =
    {
      PM.unlock_recipe("pm-geothermal-bore-mk2"),
    },
    prerequisites = {"lubricant", "pm-geothermal-energy"},
    hidden = true,
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60,
    }
  },
  {
    type = "technology",
    name = "pm-decay-inators",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/decay-inators.png",
    effects =
    {
      PM.unlock_recipe("pm-alpha-inator"),
      PM.unlock_recipe("pm-beta-inator")
    },
    prerequisites = {"pm-radiation-resistant-multimetals", "concrete"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-lead-sulfuric-acid",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/basic-sulfuric-acid.png",
    effects =
    {
        PM.unlock_recipe("pm-lead-sulfuric-acid"),
        PM.unlock_recipe("pm-ammonium-vanadate-solution")
    },
    prerequisites = {"pm-post-transition-metal-pack-unlock", "pm-nitric-acid-processing", "sulfur-processing"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },

--MARK: R-NM science
  {
    type = "technology",
    name = "pm-plastic-science-packs",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/plastic-science-bottle.png",
    effects =
    {
      PM.unlock_recipe("pm-plaster-of-nauvis"),
      PM.unlock_recipe("pm-plastic-science-mold"),
      PM.unlock_recipe("pm-filled-plastic-science-mold"),
      PM.unlock_recipe("pm-plastic-science-bottle"),
      PM.unlock_recipe("pm-plastic-transition-metal-science-pack"),
      PM.unlock_recipe("pm-plastic-advanced-transition-metal-science-pack"),
      PM.unlock_recipe("pm-plastic-advanced-advanced-transition-metal-science-pack"),
    },
    prerequisites = {"pm-flourine-processing", "pm-polymethyl-methacrylate"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-CO2-nullifying",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/CO2-nullifying.png",
    effects =
    {
      PM.unlock_recipe("pm-CO2-nullifer"),
      PM.unlock_recipe("pm-CO2-nullifying"),
      PM.unlock_recipe("pm-CO3-nullifying"),
      PM.unlock_recipe("pm-carbon-monoxide")
    },
    prerequisites = {"chemical-science-pack"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-trace-gas-refining",

    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/trace-gas-refining.png",
    effects =
    {
      PM.unlock_recipe("pm-trace-gas-seperation"),
      PM.unlock_recipe("pm-water-vapour-condensing"),
      PM.unlock_recipe("pm-argon-titanium-melting"),
      PM.unlock_recipe("pm-argon-tungsten-melting"),
      PM.unlock_recipe("pm-helium-gas-atmospheric-voiding"),
      PM.unlock_recipe("pm-argon-gas-atmospheric-voiding"),
    },
    prerequisites = {"chemical-science-pack", "pm-atmospheric-condensation"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-chemical-resin",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/chemical-based-resin.png",
    effects =
    {
      PM.unlock_recipe("pm-potassium-hydroxide"),
      PM.unlock_recipe("pm-potassium-permanganate"),
      PM.unlock_recipe("pm-acetone"),
      PM.unlock_recipe("pm-bisphenol-A"),
      PM.unlock_recipe("pm-chemical-resin")
    },
    prerequisites = {"pm-bromine-processing", "pm-potassium-processing"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-advanced-polyethylene-plastic",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-polyethylene-plastic.png",
    effects =
    {
      PM.unlock_recipe("pm-advanced-polyethylene-plastic")
    },
    prerequisites = {"pm-basic-polyethylene-plastic", "pm-chemical-resin"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-pollution-filtering",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/air-filterer-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-air-filterer"),
      PM.unlock_recipe("pm-air-filter-cleaning"),
      PM.unlock_recipe("pm-air-filterering"),
    },
    prerequisites = {"pm-CO2-nullifying"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-greenhouse",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/greenhouse-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-greenhouse"),
      PM.unlock_recipe("pm-basic-wood-growth")
    },
    prerequisites = {"chemical-science-pack", "pm-anti-bacterial-multiproperty-multimetals", "pm-wood-processing", "landfill"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-anti-bacterial-multiproperty-multimetals",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/anti-bacterial-multimetals.png",
    effects =
    {
      PM.unlock_recipe("pm-silver-anti-bacterial-tubing"),
      PM.unlock_recipe("pm-copper-anti-bacterial-tubing"),
      PM.unlock_recipe("pm-brass-anti-bacterial-tubing"),
      PM.unlock_recipe("pm-silver-anti-bacterial-panelling"),
      PM.unlock_recipe("pm-copper-anti-bacterial-panelling"),
      PM.unlock_recipe("pm-brass-anti-bacterial-panelling"),
    },
    prerequisites = {"chemical-science-pack"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-biomass-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/biomass-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-cellouse-pulp"),
      PM.unlock_recipe("pm-biomass")
    },
    prerequisites = {"pm-greenhouse"},
    unit =
    {
      count = 275,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-agar-bacteria-filtering",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/agar-solution-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-factorian-bacteria-greenhouse"),
      PM.unlock_recipe("pm-agar-solution"),
      PM.unlock_recipe("pm-bacteriaed-agar-solution"),
      PM.unlock_recipe("pm-gene-base"),
    },
    prerequisites = {"pm-greenhouse", "pm-biomass-processing"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-agar-storage",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/agar-storage.png",
    effects =
    {
      PM.unlock_recipe("pm-empty-petri-dish"),
      PM.unlock_recipe("pm-agar-petri-dish"),
      PM.unlock_recipe("pm-bacteriaed-petri-dish"),
      PM.unlock_recipe("pm-cyanobacteriaed-petri-dish"),
      PM.unlock_recipe("pm-agar-dish-emptying"),
      PM.unlock_recipe("pm-bacteriaed-dish-emptying"),
      PM.unlock_recipe("pm-cyanobacteriaed-dish-emptying")
    },
    prerequisites = {"pm-anti-bacterial-multiproperty-multimetals", "pm-agar-bacteria-filtering"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-bio-modules",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/bio-modules.png",
    effects =
    {
      PM.unlock_recipe("pm-blank-bio-module"),
      PM.unlock_recipe("pm-trace-acetonitrile"),
      PM.unlock_recipe("pm-trace-acetonitrile-looping"),
      PM.unlock_recipe("pm-acetonitrile-to-phosphoramidite"),
      PM.unlock_recipe("pm-agility-bio-module"),
      PM.unlock_recipe("pm-myostatin-structuring"),
      PM.unlock_recipe("pm-myostatin-fixing"),
      PM.unlock_recipe("pm-myostatin-oxygenation"),
      PM.unlock_recipe("pm-myostatin-nitrogenation"),
      PM.unlock_recipe("pm-strength-bio-module"),
      PM.unlock_recipe("pm-iron-sulfur-cluster"),
      PM.unlock_recipe("pm-CISD2"),
      PM.unlock_recipe("pm-health-bio-module"),
    },
    prerequisites = {"pm-anti-bacterial-multiproperty-multimetals", "pm-agar-bacteria-filtering", "pm-phosphor-processing", "sulfur-processing"},
    research_trigger =
    {
      type = "craft-fluid",
      fluid = "pm-gene-base",
      amount = 50
    }
  },
  {
    type = "technology",
    name = "pm-flourine-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/fluorite-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-flourite-crystallisation"),
      PM.unlock_recipe("pm-hydrogen-flouride"),
      PM.unlock_recipe("pm-hydroflouric-acid"),
      PM.unlock_recipe("pm-flourine"),
      PM.unlock_recipe("pm-calcium-sulfate-seperation"),
      PM.unlock_recipe("pm-calcium-chloride-seperation"),
      PM.unlock_recipe("pm-flux-container"),
      PM.unlock_recipe("pm-filled-flux-container"),
      PM.unlock_recipe("pm-used-flux-container-filling"),
      PM.unlock_recipe("pm-fluxed-palladium-nickel-froth-seperation"),
      PM.unlock_recipe("pm-fluxed-platinum-nickel-froth-seperation"),
      PM.unlock_recipe("pm-fluxed-copper-froth-seperation"),
      PM.unlock_recipe("pm-fluxed-phosphor-vapour"),
      PM.unlock_recipe("pm-fluxed-titanium-oxide")
    },
    prerequisites = {"pm-sulfur-dioxide-sulfuric-acid"},
    unit =
    {
      count = 225,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 45
    }
  },
    {
    type = "technology",
    name = "pm-polymethyl-methacrylate",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/polymethyl-methacrylate-plastic-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-copper-zinc-aluminium-catalyst"),
      PM.unlock_recipe("pm-methanol"),
      PM.unlock_recipe("pm-methyl-methacrylate"),
      PM.unlock_recipe("pm-polymethyl-methacrylate"),
      PM.unlock_recipe("pm-carbon-monoxide-atmospheric-voiding"),
    },
    prerequisites = {"pm-sulfur-dioxide-sulfuric-acid"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-alkali-metal-pack-unlock",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/alkali-metal-unlock.png",
    effects =
    {
      PM.unlock_recipe("pm-alkali-metal-science-pack")
    },
    prerequisites = {"pm-potassium-processing", "pm-caesium-processing", "pm-lithium-processing", "pm-rubidium-processing"},
    unit =
    { --ffr MOOD!! i just wanna play botless tf2 and factorio
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-potassium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/potassium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-seawater-evaporite"),
      PM.unlock_recipe("pm-potash"),
      PM.unlock_recipe("pm-anhydrite-seperation"),
      PM.unlock_recipe("pm-potassium"),
    },
    prerequisites = {"chemical-science-pack"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-caesium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/caesium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-pollucite"),
      PM.unlock_recipe("pm-fine-pollucite-powder"),
      PM.unlock_recipe("pm-pollucite-seperation"),
      PM.unlock_recipe("pm-caesium-iodine-seperation"),
      PM.unlock_recipe("pm-caesium-antimony-seperation"),
      PM.unlock_recipe("pm-caesium-hexachlorocerate-seperation"),
      PM.unlock_recipe("pm-caesium-glass-ampule")
    },
    prerequisites = {"pm-flourine-processing", "pm-potassium-processing", "pm-glass-ampules"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1}, --rgb(255,230,192)
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-chemical-weaponry",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/geneva's-neglection-magazine.png",
    effects =
    {
      PM.unlock_recipe("pm-cyanobacteriaed-agar-solution"),
      PM.unlock_recipe("pm-melatonin"),
      PM.unlock_recipe("pm-phosgene"),
      PM.unlock_recipe("pm-genevas-neglection-magazine"),
      PM.unlock_recipe("pm-genevas-neglection-shotgun-shell"),
      PM.unlock_recipe("pm-genevas-neglection-shotgun-slug"),
      PM.unlock_recipe("poison-capsule"),
      PM.unlock_recipe("slowdown-capsule")
    },
    prerequisites = {"pm-agar-bacteria-filtering"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-bromine-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/bromine-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-hydrogen-bromide"),
      PM.unlock_recipe("pm-hydrogen-bromide-seperation"),
      PM.unlock_recipe("pm-trace-bromine"),
      PM.unlock_recipe("pm-bromine"),
      PM.unlock_recipe("pm-vinyl-bromide")
    },
    prerequisites = {"chemical-science-pack"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-lithium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lithium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-leaching-field"),
      PM.unlock_recipe("pm-calcium-brine"),
      PM.unlock_recipe("pm-sodium-brine"),
      PM.unlock_recipe("pm-low-brine"),
      PM.unlock_recipe("pm-medium-brine"),
      PM.unlock_recipe("pm-high-brine"),
      PM.unlock_recipe("pm-lithium-chloride"),
      PM.unlock_recipe("pm-lithium-ore"),
      PM.unlock_recipe("pm-bromine-leeching"),
    },
    prerequisites = {"pm-flourine-processing", "pm-bromine-processing"},
    unit =
    {
      count = 375,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-rubidium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/rubidium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-caesium-rubidium-alum"),
      PM.unlock_recipe("pm-caesium-rubidium-alum-seperation"),
      PM.unlock_recipe("pm-70-to-100-rubidium-alum"),
      PM.unlock_recipe("pm-50-to-70-rubidium-alum"),
      PM.unlock_recipe("pm-30-to-50-rubidium-alum"),
      PM.unlock_recipe("pm-rubidium"),
    },
    prerequisites = {"pm-caesium-processing", "pm-potassium-processing"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-bio-walls",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/bio-wall.png",
    effects =
    {
      PM.unlock_recipe("pm-bio-wall"),
    },
    prerequisites = {"pm-agar-bacteria-filtering"},
    unit =
    {
      count = 225,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-atmospheric-ammonia",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/potassium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-ammonia-trace-gas-seperation"),
      PM.unlock_recipe("pm-ammonia-atmospheric-voiding"),
    },
    prerequisites = {"chemical-science-pack"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-glass-ampules",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/glass-ampules.png",
    effects =
    {
      PM.unlock_recipe("pm-empty-glass-ampule")
    },
    prerequisites = {"pm-trace-gas-refining"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-sulfur-dioxide-sulfuric-acid",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/basic-sulfuric-acid.png",
    effects =
    {
        PM.unlock_recipe("pm-sulfur-dioxide-sulfuric-acid"),
        PM.unlock_recipe("pm-sulfuric-phosphoric-acid")
    },
    prerequisites = {"chemical-science-pack", "sulfur-processing"},
    unit =
    {
      count = 150,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
      },
      time = 45
    }
  },

--MARK: Tier 1 science
  {
    type = "technology",
    name = "pm-molten-alloys",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/molten-alloys.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-steel"),
      PM.unlock_recipe("pm-steel-plate-cooling"),
      PM.unlock_recipe("pm-molten-brass"),
      PM.unlock_recipe("pm-brass-plate-cooling"),
      PM.unlock_recipe("pm-molten-stainless-steel"),
      PM.unlock_recipe("pm-stainless-steel-plate-cooling"),
      PM.unlock_recipe("pm-molten-kasethal"),
      PM.unlock_recipe("pm-kasethal-plate-cooling"),
    },
    prerequisites = {"pm-tempature-inators-2", "pm-flourine-processing"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },
    {
    type = "technology",
    name = "pm-grouped-plastic-science-tier-1",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/plastic-science-tier-1.png",
    effects =
    {
      PM.unlock_recipe("pm-plastic-reactive-non-metals-science-pack"),
      PM.unlock_recipe("pm-plastic-post-transition-metal-science-pack"),
    },
    prerequisites = {"pm-plastic-science-packs", "pm-post-transition-metal-pack-unlock"},
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-advanced-byproduct-handling",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-byproduct-handling.png",
    effects =
    {
      PM.unlock_recipe("pm-mixed-ore-slag-crushing"),
      PM.unlock_recipe("pm-mixed-ore-slag-leeching"),
      PM.unlock_recipe("pm-mixed-ore-slag-washing"),
      PM.unlock_recipe("pm-chromic-ferrum-leeching"),
      PM.unlock_recipe("pm-chromic-patina-leeching"),
      PM.unlock_recipe("pm-cobaltite-seperation"),
      PM.unlock_recipe("pm-ferrum"),
      PM.unlock_recipe("pm-patina")
    },
    prerequisites = {"pm-byproduct-handling", "pm-lead-sulfuric-acid"},
    unit =
    {
      count = 225,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 45
    }
  },
  {
    type = "technology",
    name = "pm-crystal-seeding",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/crystal-seeding.png",
    effects =
    {
      PM.unlock_recipe("pm-sodium-sulfite"),
      PM.unlock_recipe("pm-seed-crystal"),
      PM.unlock_recipe("pm-ruby-crystal-slurry"),
      PM.unlock_recipe("pm-citrine-crystal-slurry"),
      PM.unlock_recipe("pm-emerald-crystal-slurry"),
      PM.unlock_recipe("pm-sapphire-crystal-slurry"),
      PM.unlock_recipe("pm-lapis-lazuli-crystal-slurry"),
      PM.unlock_recipe("pm-garnet-crystal-slurry"),
      PM.unlock_recipe("pm-flourite-crystal-growing"),
      PM.unlock_recipe("pm-tungsten-crystal-growing"),
      PM.unlock_recipe("pm-scheelite-crystal-growing"),
      PM.unlock_recipe("pm-calcite-crystal-growing"),
      PM.unlock_recipe("pm-bismuth-crystal-growing"),
      PM.unlock_recipe("pm-molybdenite-crystal-growing")
    },
    prerequisites = {"pm-gemstone-processing", "pm-trace-gas-refining"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
      },
      time = 45
    },
  },
  {
    type = "technology",
    name = "pm-tin-molten-glass-casting",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/tinned-glass-melting.png",
    effects =
    {
      PM.unlock_recipe("pm-tinned-glass-melting")
    },
    prerequisites = {"pm-tempature-inators-2", "pm-glass-melting"},
    unit =
    {
      count = 250,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-lead-bismuth-solder",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lead-bismuth-solder.png",
    effects =
    {
      PM.unlock_recipe("pm-lead-liquid-solder"),
      PM.unlock_recipe("pm-bismuth-liquid-solder"),
    },
    prerequisites = {"pm-copper-tin-solder", "pm-flourine-processing", "pm-post-transition-metal-pack-unlock"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1}
      },
      time = 60
    }
  },

--MARK: MT science
  {
    type = "technology",
    name = "pm-logistics-4",
    icon_size = 256,
    icon = "__base__/graphics/technology/logistics-3.png",
    effects =
    {
      PM.unlock_recipe("express-transport-belt"),
      PM.unlock_recipe("express-underground-belt"),
      PM.unlock_recipe("express-splitter")
    },
    prerequisites = {"logistics-3", "processing-unit", "low-density-structure"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-borosilicate-glass",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/borosilicate-glass.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-borosilicate-glass"),
      PM.unlock_recipe("pm-borosilicate-glass-cooling"),
      PM.unlock_recipe("pm-borosilicate-science-bottle"),
      PM.unlock_recipe("pm-borosilicate-glass-fibers"),
      PM.unlock_recipe("pm-borosilicate-module-speed-light"),
      PM.unlock_recipe("pm-borosilicate-module-efficiency-light"),
      PM.unlock_recipe("pm-borosilicate-module-productivity-light"),
      PM.unlock_recipe("pm-borosilicate-empty-reactor-cell"),
      PM.unlock_recipe("pm-borosilicate-empty-glass-ampule"),
      PM.unlock_recipe("pm-borosilicate-magneto-orbital-trap")
    },
    prerequisites = {"pm-metalloid-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-yttrium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/yttrium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-mixed-bastnasite"),
      PM.unlock_recipe("pm-mixed-bastnasite-crushing"),
      PM.unlock_recipe("pm-bastnasite-Y-seperation"),
      PM.unlock_recipe("pm-bastnasite-C-seperation"),
      PM.unlock_recipe("pm-yttrium-fluoride"),
      PM.unlock_recipe("pm-yttrium-ore"),
      PM.unlock_recipe("pm-yttrium-catalyst"),
      PM.unlock_recipe("pm-yttrium-ethylene-polymerisation"),
    },
    prerequisites = {"pm-metalloid-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-intermediate-casting",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/intermediate-casting.png",
    effects =
    {
      PM.unlock_recipe("pm-copper-wire-casting"),
      PM.unlock_recipe("pm-gold-wire-casting"),
      PM.unlock_recipe("pm-indium-wire-casting"),
      PM.unlock_recipe("pm-iron-gear-casting"),
      PM.unlock_recipe("pm-brass-gear-casting"),
    },
    prerequisites = {"pm-tempature-inators-2", "pm-metalloid-pack-unlock"},
    unit =
      {
        count = 350,
        ingredients =
        {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
          {"pm-metalloid-science-pack", 1},
        },
        time = 80,
      }
  },
  {
    type = "technology",
    name = "pm-advanced-material-processing-3",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-material-processing-3.png",
    effects =
    {
      PM.unlock_recipe("pm-heat-furnace"),
      PM.unlock_recipe("pm-electric-furnace-2"),
      PM.unlock_recipe("pm-blast-furnace"),
      PM.unlock_recipe("pm-reverberatory-furnace"),
      PM.unlock_recipe("heat-pipe"),
      PM.unlock_recipe("pm-heat-pipe-3"),
    },
    prerequisites = {"pm-silicone-processing", "advanced-material-processing-2", "pm-fluid-burning-energy", "processing-unit"},
    unit =
      {
        count = 325,
        ingredients =
        {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
          {"pm-metalloid-science-pack", 1},
        },
        time = 80,
      }
  },
  {
    type = "technology",
    name = "pm-silicone-processing",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/technology/silicone-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-methyl-chloride"),
      PM.unlock_recipe("pm-tri-to-dichlorosilane"),
      PM.unlock_recipe("pm-di-to-trichlorosilane"),
      PM.unlock_recipe("pm-dimethyldichlorosilane"),
      PM.unlock_recipe("pm-liquid-silicone")
    },
    prerequisites = {"pm-metalloid-pack-unlock"},
    unit =
      {
        count = 350,
        ingredients =
        {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
          {"pm-metalloid-science-pack", 1},
        },
        time = 60,
      }
  },
  {
    type = "technology",
    name = "pm-tempature-inators-3",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/temperature-inators-3.png",
    effects =
    {
      PM.unlock_recipe("pm-polydimethylsiloxane"),
      PM.unlock_recipe("pm-light-coolant"),
      PM.unlock_recipe("pm-hot-light-coolant-cooling"),
      PM.unlock_recipe("pm-light-coolant-flourite-crystallisation"),
      PM.unlock_recipe("pm-light-coolant-bismuth-ore"),
      PM.unlock_recipe("pm-light-coolant-calcium-sulfate-chunks"),
      PM.unlock_recipe("pm-molten-inator-3"),
      PM.unlock_recipe("pm-cold-inator-3"),
      PM.unlock_recipe("pm-ammonium-tetrafluoroberyllate")
    },
    prerequisites = {"pm-silicone-processing", "pm-tempature-inators-2", "processing-unit"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-haber-bosch-ammonia",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/potassium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-haber-bosch-ammonia"),
      PM.unlock_recipe("pm-nitrous-iron-seperation")
    },
    prerequisites = {"pm-yttrium-processing"},
    unit =
    {
      count = 350,
      ingredients =
      {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
          {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-advanced-iron-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-iron-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-pig-iron"),
      PM.unlock_recipe("pm-mixed-molten-iron"),
      PM.unlock_recipe("pm-wrought-iron"),
      PM.unlock_recipe("pm-wrought-iron-seperation"),
      PM.unlock_recipe("pm-combined-ore-slab"),
      PM.unlock_recipe("pm-combined-ore-slab-crushing")
    },
    prerequisites = {"pm-advanced-material-processing-3"},
    unit =
    {
      count = 425,
      ingredients =
      {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
          {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-advanced-copper-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-copper-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-copper-powder"),
      PM.unlock_recipe("pm-powdered-copper-frothing"),
      PM.unlock_recipe("pm-matte-copper"),
      PM.unlock_recipe("pm-blister-copper"),
      PM.unlock_recipe("pm-fire-refined-copper"),
      PM.unlock_recipe("pm-fire-refined-copper-seperation"),
      PM.unlock_recipe("pm-combined-ore-slab"),
      PM.unlock_recipe("pm-combined-ore-slab-crushing")
    },
    prerequisites = {"pm-advanced-material-processing-3"},
    unit =
    {
      count = 425,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-advanced-nickel-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-nickel-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-powdered-nickel-frothing"),
      PM.unlock_recipe("pm-matte-nickel"),
      PM.unlock_recipe("pm-mixed-nickel-concentrate"),
      PM.unlock_recipe("pm-high-purity-nickel-powder"),
      PM.unlock_recipe("pm-nickel-sulfate"),
      PM.unlock_recipe("pm-nickel-sulfate-seperation"),
      PM.unlock_recipe("pm-combined-ore-slab"),
      PM.unlock_recipe("pm-combined-ore-slab-crushing")
    },
    prerequisites = {"pm-advanced-material-processing-3"},
    unit =
    {
      count = 425,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
  }, --KILL JHON LENNON!
  {
    type = "technology",
    name = "pm-advanced-zinc-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-zinc-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-powdered-zinc-frothing"),
      PM.unlock_recipe("pm-zinc-sulfide-concentrate"),
      PM.unlock_recipe("pm-zinc-oxide"),
      PM.unlock_recipe("pm-zinc-vapour"),
      PM.unlock_recipe("pm-zinc-vapour-condensing"),
      PM.unlock_recipe("pm-zinc-tailings-cleaning"),
      PM.unlock_recipe("pm-combined-ore-slab"),
      PM.unlock_recipe("pm-combined-ore-slab-crushing")
    },
    prerequisites = {"pm-advanced-material-processing-3"},
    unit =
    {
      count = 425,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-octane-fuel-canisters",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/octane-fuel-canisters.png",
    effects =
    {
      PM.unlock_recipe("pm-octane-processing"),
      PM.unlock_recipe("pm-N-octane-cracking"),
      PM.unlock_recipe("pm-2-3-3-trimethylpentane-cracking"),
      PM.unlock_recipe("pm-N-octane-solid-fuel"),
      PM.unlock_recipe("pm-iso-octane-solid-fuel"),
      PM.unlock_recipe("pm-2-3-3-trimethylpentane-solid-fuel"),
      PM.unlock_recipe("pm-naptha-to-octane-fuel-canister"),
      PM.unlock_recipe("pm-kerosene-to-octane-fuel-canister"),
      PM.unlock_recipe("pm-diesel-to-octane-fuel-canister"),
      PM.unlock_recipe("pm-petrol-to-octane-fuel-canister")
    },
    prerequisites = {"pm-metalloid-pack-unlock", "pm-kerosene-fuel-canisters", "pm-diesel-fuel-canisters", "pm-naptha-fuel-canisters", "pm-petrol-fuel-canisters"},
    unit =
    {
      count = 400,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-washing-plant-3",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/washing-plant-3-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-washing-plant-3"),
    },
    prerequisites = {"pm-washing-plant-2", "pm-silicone-processing", "processing-unit"},
    unit =
    {
      count = 400,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-cadmium-telluride",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/cadmium-telluride.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-cadmium-telluride"),
      PM.unlock_recipe("pm-cadmium-telluride")
    },
    prerequisites = {"pm-tempature-inators-3"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-advanced-vanadium-oxide",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-vanadium-oxide.png",
    effects =
    {
      PM.unlock_recipe("pm-sodium-metavanadate"),
      PM.unlock_recipe("pm-red-cake-precipitate"),
      PM.unlock_recipe("pm-better-vanadium-oxide")
    },
    prerequisites = {"pm-tempature-inators-3"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-electric-boiler-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/electric-boiler.png",
    effects =
    {
      PM.unlock_recipe("pm-electric-boiler-2")
    },
    prerequisites = {"pm-electric-boiler", "pm-silicone-processing", "processing-unit"},
    unit =
    {
      count = 400,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-molten-metal-mixing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/intermediate-casting.png",
    effects =
    {
        PM.unlock_recipe("pm-molten-arsenic-lead"),
        PM.unlock_recipe("pm-molten-silicon-aluminium"),
        PM.unlock_recipe("pm-molten-chromium-manganese"),
        PM.unlock_recipe("pm-molten-platinum-gold"),
    },
    prerequisites = {"pm-advanced-material-processing-3"},
    unit =
      {
        count = 350,
        ingredients =
        {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
          {"pm-metalloid-science-pack", 1},
        },
        time = 80,
      }
  },

--MARK: AM science
 {
    type = "technology",
    name = "pm-fertiliser",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/fertiliser-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-fertiliser"),
      PM.unlock_recipe("pm-fertilised-wood-growth"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock", "pm-greenhouse"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1}
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-francium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/francium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-magneto-orbital-trap"),
      PM.unlock_recipe("pm-francium-forming"),
      PM.unlock_recipe("pm-magneto-orbital-trap-seperation"),
      PM.unlock_recipe("pm-francium-glass-ampule"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock", "pm-glass-ampules"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-advanced-sodium-extraction",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-sodium-extraction.png",
    effects =
    {
      PM.unlock_recipe("pm-sodium-bicarbonate"),
      PM.unlock_recipe("pm-sodium-carbonate"),
      PM.unlock_recipe("pm-sodium-carbonate-seperation"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 375,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-vacuum-tubes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/vacuum-tubes.png",
    effects =
    {
      PM.unlock_recipe("pm-vacuum-tube-getter"),
      PM.unlock_recipe("pm-vacuum-tube"),
      PM.unlock_recipe("pm-borosilicate-vacuum-tube")
    },
    prerequisites = {"pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-lithium-ion-battery",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lithium-ion-battery.png",
    effects =
    {
      PM.unlock_recipe("pm-lithium-ion-battery")
    },
    prerequisites = {"pm-ethylene-carbonate"},
    unit =
    {
      count = 325,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-lithium-sulfur-battery",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lithium-sulfur-battery.png",
    effects =
    {
      PM.unlock_recipe("pm-lithium-sulfur-battery"),
    },
    prerequisites = {"pm-ethylene-carbonate"},
    unit =
    {
      count = 325,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-advanced-battery-charging-1",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-battery-charging.png",
    effects =
    {
      PM.unlock_recipe("pm-charged-lithium-sulfur-battery"),
      PM.unlock_recipe("pm-lithium-sulfur-battery-fixing")
    },
    prerequisites = {"pm-basic-battery-charging", "pm-lithium-sulfur-battery"},
    unit =
    {
      count = 400,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-ethylene-carbonate",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/ethylene-carbonate.png",
    effects =
    {
      PM.unlock_recipe("pm-ethylene-carbonate"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-lithium-ion-logistic-robotics",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lithium-logistic-robotics.png",
    effects =
    {
      PM.unlock_recipe("pm-lithium-logistic-robot")
    },
    prerequisites = {"pm-lithium-ion-battery", "processing-unit", "logistic-robotics"},
    unit =
    {
      count = 400,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-lithium-ion-construction-robotics",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lithium-construction-robotics.png",
    effects =
    {
      PM.unlock_recipe("pm-lithium-construction-robot")
    },
    prerequisites = {"pm-lithium-ion-battery", "processing-unit", "construction-robotics"},
    unit =
    {
      count = 400,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-advanced-pollution-filtering",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/air-filterer-2.png",
    effects =
    {
      PM.unlock_recipe("pm-lithium-hydroxide"),
      PM.unlock_recipe("pm-lithium-bromide"),
      PM.unlock_recipe("pm-advanced-air-filter"),
      PM.unlock_recipe("pm-advanced-air-filter-cleaning"),
      PM.unlock_recipe("pm-better-air-filterering"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock", "pm-pollution-filtering"},
    unit =
    {
      count = 425,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-advanced-atmospheric-condensation",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/better-atmospheric-condensation.png",
    effects =
    {
      PM.unlock_recipe("pm-advanced-oxygen-air-filter"),
      PM.unlock_recipe("pm-advanced-nitrogen-air-filter"),
      PM.unlock_recipe("pm-advanced-chlorine-air-filter"),
      PM.unlock_recipe("pm-advanced-carbon-dioxide-air-filter"),
      PM.unlock_recipe("pm-advanced-trace-gas-air-filter"),
      PM.unlock_recipe("pm-advanced-oxygen-atmosphere-filtering"),
      PM.unlock_recipe("pm-advanced-nitrogen-atmosphere-filtering"),
      PM.unlock_recipe("pm-advanced-chlorine-atmosphere-filtering"),
      PM.unlock_recipe("pm-advanced-carbon-dioxide-atmosphere-filtering"),
      PM.unlock_recipe("pm-advanced-trace-gas-atmosphere-filtering"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock", "pm-atmospheric-condensation"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-polytetrafluoroethylene-plastic",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/polytetrafluoroethylene-plastic-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-methyl-chloride"),
      PM.unlock_recipe("pm-chloronated-solution"),
      PM.unlock_recipe("pm-chloronated-solution-seperation"),
      PM.unlock_recipe("pm-carbon-tetrachloride-seperation"),
      PM.unlock_recipe("pm-tetrafluoroethylene"),
      PM.unlock_recipe("pm-polytetrafluoroethylene"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-advanced-sulfur-extraction",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/better-sulfur-extraction.png",
    effects =
    {
      PM.unlock_recipe("pm-sulfur-dioxide"),
      PM.unlock_recipe("pm-sulfur-trioxide"),
      PM.unlock_recipe("pm-oleum"),
      PM.unlock_recipe("pm-better-sulfuric-acid"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock", "pm-caesium-processing"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-iodine-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/iodine-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-acidic-brine"),
      PM.unlock_recipe("pm-iodine-solution"),
      PM.unlock_recipe("pm-hydrogen-iodide"),
      PM.unlock_recipe("pm-iodine"),
      PM.unlock_recipe("pm-iodine-vanadate-solution-seperation"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 325,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-molten-potassium-glass",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/molten-potassium-salts.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-potassium-salts"),
      PM.unlock_recipe("pm-potassium-salt-glass")
    },
    prerequisites = {"pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-FUCK",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/FUCK-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-francium-ultracool-centrifugal-kabbalism"),
    },
    prerequisites = {"pm-francium-processing"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
    {
    type = "technology",
    name = "pm-lithium-battery-equipment",
    icon_size = 256,
    icons = util.technology_icon_constant_equipment("__periodic-madness__/graphics/technology/lithium-battery-equipment.png"),
    effects =
    {
      PM.unlock_recipe("pm-lithium-sulfur-battery-equipment")
    },
    prerequisites = {"pm-lithium-sulfur-battery", "processing-unit"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-alkaline-earth-metal-pack-unlock",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/alkaline-earth-metal-unlock.png",
    effects =
    {
      PM.unlock_recipe("pm-alkaline-earth-metal-science-pack")
    },
    prerequisites = {"pm-magnesium-processing", "pm-strontium-processing", "pm-barium-processing", "pm-radium-processing", "pm-beryllium-processing"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-magnesium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/magnesium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-dolomite"),
      PM.unlock_recipe("pm-magnesium-hydroxide"),
      PM.unlock_recipe("pm-magnesium-oxide"),
      PM.unlock_recipe("pm-magnesium-ore"),
      PM.unlock_recipe("pm-molten-magnesium"),
      PM.unlock_recipe("pm-magnesium-plate"),
      PM.unlock_recipe("pm-calcium-silicate-seperation")
    },
    prerequisites = {"pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-strontium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/strontium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-celestine"),
      PM.unlock_recipe("pm-strontium-black-ash"),
      PM.unlock_recipe("pm-strontium-sulfide-solution"),
      PM.unlock_recipe("pm-strontium-sulfide"),
      PM.unlock_recipe("pm-strontium-carbonate"),
      PM.unlock_recipe("pm-strontium-ore")
    },
    prerequisites = {"pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-barium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/barium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-baryte-ore"),
      PM.unlock_recipe("pm-baryte-ore-crushing"),
      PM.unlock_recipe("pm-mixed-baryte-ore-frothing"),
      PM.unlock_recipe("pm-barium-tailings-looping"),
      PM.unlock_recipe("pm-pure-baryte"),
      PM.unlock_recipe("pm-barium-nitrate"),
      PM.unlock_recipe("pm-barium-vapour"),
      PM.unlock_recipe("pm-barium-ore")
    },
    prerequisites = {"pm-alkali-metal-pack-unlock", "pm-nitric-acid-processing"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-radium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/radium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-barium-radium-sulfate"),
      PM.unlock_recipe("pm-barium-radium-carbonate"),
      PM.unlock_recipe("pm-barium-radium-carbonate-seperation"),
      PM.unlock_recipe("pm-radium-chloride"),
      PM.unlock_recipe("pm-radium-ore"),
      PM.unlock_recipe("pm-sulfur-dichloride-seperation"),
      PM.unlock_recipe("pm-sulfur-dichloride-to-hydrogen-sulfide")
    },
    prerequisites = {"pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-beryllium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/beryllium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-beryl"),
      PM.unlock_recipe("pm-beryl-powder"),
      PM.unlock_recipe("pm-beryllium-sulfate"),
      PM.unlock_recipe("pm-beryllium-hydroxide"),
      PM.unlock_recipe("pm-cold-ammonium-tetrafluoroberyllate"),
      PM.unlock_recipe("pm-beryllium-ore"),
      PM.unlock_recipe("pm-beryllium-plate"),
      PM.unlock_recipe("pm-molten-beryllium"),
      PM.unlock_recipe("pm-beryllium-plate-cooling"),
      PM.unlock_recipe("pm-aluminium-sulfate-seperation")
    },
    prerequisites = {"pm-magnesium-processing"},
    unit =
    {
      count = 300,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-agar-offgassing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-bacteriaed-agar-methyl-chloride-offgassing"),
      PM.unlock_recipe("pm-bacteriaed-agar-hydrogen-sulfide-offgassing"),
      PM.unlock_recipe("pm-cyanobacteriaed-agar-ammonia-offgassing")
    },
    prerequisites = {"pm-agar-bacteria-filtering", "pm-alkali-metal-pack-unlock"},
    unit =
    {
      count = 400,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-nitrobenzene-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/nitrobenzene-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-nitrobenzene-mixed-acid"),
      PM.unlock_recipe("pm-nitrobenzene"),
      PM.unlock_recipe("pm-nitrobenzene-to-burning-oil")
    },
    prerequisites = {"pm-iodine-processing"},
    unit =
    {
      count = 400,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-lithium-sulfur-electric-energy-accumulators",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lithium-sulfur-battery.png",
    effects =
    {
      PM.unlock_recipe("pm-lithium-sulfur-accumulator"),
    },
    prerequisites = {"pm-lithium-sulfur-battery", "electric-energy-accumulators"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },

--MARK: Tier 2 science
  {
    type = "technology",
    name = "pm-grouped-plastic-science-tier-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/plastic-science-tier-2.png",
    effects =
    {
      PM.unlock_recipe("pm-plastic-alkali-metal-science-pack"),
      PM.unlock_recipe("pm-plastic-metalloid-science-pack"),
    },
    prerequisites = {"pm-alkali-metal-pack-unlock", "pm-metalloid-pack-unlock"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-lithium-battery-mk2-equipment",
    icon_size = 256,
    icons = util.technology_icon_constant_equipment("__periodic-madness__/graphics/technology/lithium-battery-mk2-equipment.png"),
    effects =
    {
      PM.unlock_recipe("pm-lithium-sulfur-battery-mk2-equipment")
    },
    prerequisites = {"pm-lithium-battery-equipment", "low-density-structure"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
  },
   {
    type = "technology",
    name = "pm-advanced-electronic-components",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-electronic-components.png",
    effects =
    {
      PM.unlock_recipe("pm-garnet-saw"),
      PM.unlock_recipe("pm-silicon-wafer"),
      PM.unlock_recipe("pm-barely-etched-silicon-wafer"),
      PM.unlock_recipe("pm-etched-silicon-wafer"),
      PM.unlock_recipe("pm-advanced-electronic-circuit-breadboard"),
      PM.unlock_recipe("pm-advanced-electronic-integrated-circuits"),
      PM.unlock_recipe("pm-advanced-fluid-circuit-breadboard"),
      PM.unlock_recipe("pm-advanced-fluid-integrated-circuits"),
      PM.unlock_recipe("pm-advanced-advanced-circuit-breadboard"),
      PM.unlock_recipe("pm-advanced-advanced-integrated-circuits"),
      PM.unlock_recipe("pm-advanced-processing-circuit-breadboard"),
      PM.unlock_recipe("pm-better-processing-integrated-circuits"),
      PM.unlock_recipe("pm-advanced-semiconductor"),
    },
    prerequisites = {"pm-metalloid-pack-unlock"},
    unit =
      {
        count = 450,
        ingredients =
        {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
          {"chemical-science-pack", 1},
          {"pm-alkali-metal-science-pack", 1},
          {"pm-metalloid-science-pack", 1},
        },
        time = 80,
      }
  },
  {
    type = "technology",
    name = "pm-astatine-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/astatine-processing.png",
    effects =
    {
      PM.unlock_recipe("centrifuge"),
      PM.unlock_recipe("pm-mixed-trace-astatine"),
      PM.unlock_recipe("pm-mixed-astatine-magneto-orbital-trap"),
      PM.unlock_recipe("pm-mixed-astatine-MOT-emptying"),
      PM.unlock_recipe("pm-astatine-isotope-rearranging"),
      PM.unlock_recipe("pm-polonium-sassxolotl-enrichment"),
      PM.unlock_recipe("pm-francium-PTx86-enrichment")
    },
    prerequisites = {"pm-polonium-processing", "pm-metalloid-pack-unlock", "pm-francium-processing"},
    unit =
      {
        count = 450,
        ingredients =
        {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"chemical-science-pack", 1},
          {"pm-alkali-metal-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
          {"pm-metalloid-science-pack", 1},
        },
        time = 80,
      }
  },
  {
    type = "technology",
    name = "pm-osmium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/osmium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-osmium-filtered-anode-sludge"),
      PM.unlock_recipe("pm-osmium-oxide"),
      PM.unlock_recipe("pm-osmium-ore"),
      PM.unlock_recipe("pm-acetone-osmium-ore"),
      PM.unlock_recipe("pm-molten-osmiridium"),
      PM.unlock_recipe("pm-osmiridium-plate"),
    },
    prerequisites = {"pm-iridium-processing", "pm-ruthenium-processing"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
},
{
    type = "technology",
    name = "pm-iridium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/iridium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-aqua-regia"),
      PM.unlock_recipe("pm-nitrosyl-seperation"),
      PM.unlock_recipe("pm-anode-mud"),
      PM.unlock_recipe("pm-anode-sludge-seperation"),
      PM.unlock_recipe("pm-lightly-seperated-anode-mud"),
      PM.unlock_recipe("pm-heavily-seperated-anode-mud"),
      PM.unlock_recipe("pm-filtered-anode-sludge"),
      PM.unlock_recipe("pm-iridium-filtered-anode-sludge"),
      PM.unlock_recipe("pm-iridium-sponge"),
      PM.unlock_recipe("pm-acetone-iridium-sponge"),
      PM.unlock_recipe("pm-iridium-ore"),
      PM.unlock_recipe("pm-iridium-plate")
    },
    prerequisites = {"pm-metalloid-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
 },
  {
    type = "technology",
    name = "pm-tantalum-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/tantalum-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-coltan"),
      PM.unlock_recipe("pm-coltan-powder"),
      PM.unlock_recipe("pm-tantalite-niobite-tailings"),
      PM.unlock_recipe("pm-tantalite-oxide"),
      PM.unlock_recipe("pm-tantalum-ore"),
      PM.unlock_recipe("pm-tantalum-plate"),
      PM.unlock_recipe("pm-niobite-waste-water"),
      PM.unlock_recipe("pm-niobite-waste-looping")
    },
    prerequisites = {"pm-metalloid-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-niobium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/niobium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-coltan"),
      PM.unlock_recipe("pm-coltan-powder"),
      PM.unlock_recipe("pm-tantalite-niobite-tailings"),
      PM.unlock_recipe("pm-niobite-oxide"),
      PM.unlock_recipe("pm-niobium-ore"),
      PM.unlock_recipe("pm-niobium-plate"),
      PM.unlock_recipe("pm-tantalite-waste-water"),
      PM.unlock_recipe("pm-tantalite-waste-looping")
    },
    prerequisites = {"pm-metalloid-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-ruthenium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/ruthenium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-aqua-regia"),
      PM.unlock_recipe("pm-nitrosyl-seperation"),
      PM.unlock_recipe("pm-anode-mud"),
      PM.unlock_recipe("pm-anode-sludge-seperation"),
      PM.unlock_recipe("pm-lightly-seperated-anode-mud"),
      PM.unlock_recipe("pm-heavily-seperated-anode-mud"),
      PM.unlock_recipe("pm-filtered-anode-sludge"),
      PM.unlock_recipe("pm-ruthenium-filtered-anode-sludge"),
      PM.unlock_recipe("pm-ammonium-ruthenium-chloride"),
      PM.unlock_recipe("pm-acetone-ammonium-ruthenium-chloride"),
      PM.unlock_recipe("pm-ruthenium-ore"),
      PM.unlock_recipe("pm-ruthenium-plate"),
      PM.unlock_recipe("pm-molten-ruthenium"),
      PM.unlock_recipe("pm-ruthenium-plate-cooling")
    },
    prerequisites = {"pm-metalloid-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
 },
  {
    type = "technology",
    name = "pm-rhodium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/rhodium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-aqua-regia"),
      PM.unlock_recipe("pm-nitrosyl-seperation"),
      PM.unlock_recipe("pm-anode-mud"),
      PM.unlock_recipe("pm-anode-sludge-seperation"),
      PM.unlock_recipe("pm-lightly-seperated-anode-mud"),
      PM.unlock_recipe("pm-heavily-seperated-anode-mud"),
      PM.unlock_recipe("pm-filtered-anode-sludge"),
      PM.unlock_recipe("pm-rhodium-filtered-anode-sludge"),
      PM.unlock_recipe("pm-rhodium-chunks"),
      PM.unlock_recipe("pm-rhodium-ore"),
      PM.unlock_recipe("pm-rhodium-plate"),
      PM.unlock_recipe("pm-molten-rhodium"),
      PM.unlock_recipe("pm-rhodium-plate-cooling")
    },
    prerequisites = {"pm-metalloid-pack-unlock"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
 },
  {
    type = "technology",
    name = "pm-rhenium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/rhenium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-molybdenum-porphyry-deposit"),
      PM.unlock_recipe("pm-molybdenum-porphyry-seperation"),
      PM.unlock_recipe("pm-rhenium-oxide"),
      PM.unlock_recipe("pm-perrhenic-acid"),
      PM.unlock_recipe("pm-ammonium-perrhenate"),
      PM.unlock_recipe("pm-rhenium-ore"),
      PM.unlock_recipe("pm-rhenium-plate")
    },
    prerequisites = {"pm-metalloid-pack-unlock", "pm-nitric-acid-processing"},
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 80
    }
 },
  {
    type = "technology",
    name = "pm-advanced-advanced-advanced-transition-metal-pack-unlock",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-advanced-advanced-transition-metal-unlock.png",
    effects =
    {
      PM.unlock_recipe("pm-tantalum-advanced-advanced-advanced-transition-metal-science-pack"),
      PM.unlock_recipe("pm-niobium-advanced-advanced-advanced-transition-metal-science-pack")
    },
    prerequisites = {"pm-osmium-processing", "pm-yttrium-processing", "pm-tantalum-processing", "pm-niobium-processing", "pm-rhodium-processing", "pm-rhenium-processing"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
      },
      time = 120
    }
  },

--MARK: AA-ATM science
  {
    type = "technology",
    name = "pm-light-lubricant",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/light-lubricant.png",
    effects =
    {
      PM.unlock_recipe("pm-polydimethylsiloxane"),
      PM.unlock_recipe("pm-light-lubricant"),
      PM.unlock_recipe("pm-light-lube-electric-engine-unit"),
      PM.unlock_recipe("pm-light-lube-solar-cell")
    },
    prerequisites = {"pm-advanced-advanced-advanced-transition-metal-pack-unlock", "lubricant", "pm-silicone-processing"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-circuit-megassembler-MK2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/circuit-megassembler-mk2.png",
    effects =
    {
      PM.unlock_recipe("pm-circuit-megassembler-MK2")
    },
    prerequisites = {"pm-advanced-electric-engine-unit", "pm-circuit-megassembler"},
    unit =
    {
      count = 650,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-osmium-fluid-handling",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/osmium-fluid-handling.png",
    effects =
    {
      PM.unlock_recipe("pm-osmium-pipe"),
      PM.unlock_recipe("pm-osmium-pipe-to-ground")
    },
    prerequisites = {"pm-advanced-advanced-advanced-transition-metal-pack-unlock", "fluid-handling"},
    unit =
    {
      count = 475,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-advanced-electric-engine-unit",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-electric-engine-unit.png",
    effects =
    {
      PM.unlock_recipe("pm-tantalum-contacts"),
      PM.unlock_recipe("pm-niobium-contacts"),
      PM.unlock_recipe("pm-tantalum-advanced-electric-engine-unit"),
      PM.unlock_recipe("pm-niobium-advanced-electric-engine-unit")
    },
    prerequisites = {"pm-light-lubricant", "processing-unit"},
    unit =
    {
      count = 475,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-sideserters",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/sideserters.png",
    effects =
    {
      PM.unlock_recipe("pm-sideserter"),
      PM.unlock_recipe("pm-long-handed-sideserter"),
      PM.unlock_recipe("pm-bulk-sideserter")
    },
    prerequisites = {"pm-advanced-electric-engine-unit", "processing-unit"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-inconel-625-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/inconel-625-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-inconel-625-precursor-alloy"),
      PM.unlock_recipe("pm-inconel-625-precursor-billet"),
      PM.unlock_recipe("pm-molten-inconel-625"),
      PM.unlock_recipe("pm-inconel-625-plate")
    },
    prerequisites = {"pm-advanced-advanced-advanced-transition-metal-pack-unlock"},
    unit =
    {
      count = 475,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-inconel-heating-coils",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/inconel-625-heating-coils.png",
    effects =
    {
      PM.unlock_recipe("pm-inconel-625-heating-coil")
    },
    prerequisites = {"pm-inconel-625-processing", "pm-kasethal-heating-coils"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-technectium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/technectium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-molybdenum-99"),
      PM.unlock_recipe("pm-trace-technectium-99"),
      PM.unlock_recipe("pm-technectium-99")
    },
    prerequisites = {"pm-advanced-advanced-advanced-transition-metal-pack-unlock"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-dubnium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/dubnium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-trace-dubnium"),
      PM.unlock_recipe("pm-usable-dubnium")
    },
    prerequisites = {"pm-advanced-advanced-advanced-transition-metal-pack-unlock"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-experimental-research-data",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/experimental-research-data.png",
    effects =
    {
      PM.unlock_recipe("pm-experimental-research-data")
    },
    prerequisites = {"pm-technectium-processing", "pm-dubnium-processing", "processing-unit"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-automation-4",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/automation-4.png",
    effects =
    {
      PM.unlock_recipe("pm-assembling-machine-4")
    },
    prerequisites = {"pm-advanced-electric-engine-unit", "automation-3"},
    unit =
    {
      count = 550,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-rhenium-platinum-catalyst",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/rhenium-platinum-catalysts.png",
    effects =
    {
      PM.unlock_recipe("pm-rhenium-platinum-catalyst")
    },
    prerequisites = {"pm-advanced-advanced-advanced-transition-metal-pack-unlock"},
    research_trigger =
    {
      type = "craft-item",
      item = "pm-rhenium-plate",
      count = 25
    }
  },
  {
    type = "technology",
    name = "pm-advanced-molybdenum-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-molybdenum-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-molybdenite-oxide"),
      PM.unlock_recipe("pm-ammonium-molybdate"),
      PM.unlock_recipe("pm-ammonium-dimolybdate"),
      PM.unlock_recipe("pm-molybdenum-trioxide"),
      PM.unlock_recipe("pm-advanced-molybdenum-ore")
    },
    prerequisites = {"pm-rhenium-platinum-catalyst"},
    unit =
    {
      count = 475,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-acqua-molybdenum-porphyry-seperation",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/acqua-molybdenum-porphyry-seperation.png",
    effects =
    {
      PM.unlock_recipe("pm-acqua-molybdenum-porphyry-seperation")
    },
    prerequisites = {"pm-rhenium-platinum-catalyst"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-advanced-octane-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-octane-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-advanced-octane-processing")
    },
    prerequisites = {"pm-rhenium-platinum-catalyst", "pm-octane-fuel-canisters"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-advanced-crude-oil-fractional-distillation",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-advanced-crude-oil-fractional-distillation")
    },
    prerequisites = {"pm-rhenium-platinum-catalyst"},
    unit =
    {
      count = 550,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-mixing-material-processing-3",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/mixing-material-processing-3.png",
    effects =
    {
        PM.unlock_recipe("pm-mixing-tank-3")
    },
    prerequisites = {"pm-advanced-electric-engine-unit", "pm-mixing-material-processing-2"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-advanced-steam-turbine",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-steam-turbine.png",
    effects =
    {
      PM.unlock_recipe("pm-advanced-steam-turbine")
    },
    prerequisites = {"pm-advanced-electric-engine-unit",},
    unit =
    {
      count = 550,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-molten-metal-mixing-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/intermediate-casting.png",
    effects =
    {
        PM.unlock_recipe("pm-molten-palladium-rhodium"),
        PM.unlock_recipe("pm-molten-titanium-ruthenium")
    },
    prerequisites = {"pm-molten-metal-mixing", "pm-advanced-advanced-advanced-transition-metal-pack-unlock"},
    unit =
      {
        count = 500,
        ingredients =
        {
            {"automation-science-pack", 1},
            {"logistic-science-pack", 1},
            {"pm-advanced-advanced-transition-metal-science-pack", 1},
            {"pm-post-transition-metal-science-pack", 1},
            {"pm-metalloid-science-pack", 1},
            {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
        },
        time = 80,
      }
  },


--MARK: AEM science
{
    type = "technology",
    name = "pm-rocket-control-unit",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/rocket-control-unit.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-strontium-glass"),
      PM.unlock_recipe("pm-strontium-glass"),
      PM.unlock_recipe("pm-CRT-framing"),
      PM.unlock_recipe("pm-CRT-screen"),
      PM.unlock_recipe("pm-CRT"),
      PM.unlock_recipe("pm-rocket-control-unit")
    },
    prerequisites = {"pm-vacuum-tubes", "pm-alkaline-earth-metal-pack-unlock", "processing-unit"},
    unit =
      {
        count = 450,
        ingredients =
        {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"pm-advanced-advanced-transition-metal-science-pack", 1},
          {"chemical-science-pack", 1},
          {"pm-alkali-metal-science-pack", 1},
          {"pm-alkaline-earth-metal-science-pack", 1}
        },
        time = 120,
      }
},
{
    type = "technology",
    name = "pm-solar-energy-3",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/solar-energy-3.png",
    effects =
    {
      PM.unlock_recipe("pm-solar-panel-3"),
    },
    prerequisites = {"pm-magnesium-chloride", "pm-cadmium-telluride", "pm-solar-energy-2"},
    unit =
    {
      count = 550,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 120,
    }
  },
  {
    type = "technology",
    name = "pm-solar-panel-equipment-3",
    icon_size = 256,
    icons = util.technology_icon_constant_equipment(
    "__periodic-madness__/graphics/technology/solar-panel-equipment-3.png"),
    prerequisites = {"pm-solar-panel-equipment-2", "pm-magnesium-chloride", "low-density-structure"},
    effects =
    {
      PM.unlock_recipe("pm-solar-panel-equipment-3")
    },
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 100
    },
  },
  {
    type = "technology",
    name = "pm-advanced-calcium-extraction",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/calcium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-mixed-calcium-rock"),
      PM.unlock_recipe("pm-calcium-hydroxide-slurry"),
      PM.unlock_recipe("pm-advanced-calcite"),
      PM.unlock_recipe("pm-calcium-oxide"),
      PM.unlock_recipe("pm-alumnotheric-calcium")
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock", "pm-calcium-processing"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 80
    },
  },
  {
    type = "technology",
    name = "pm-calcium-sulfate-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/calcium-sulfate-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-calcium-sulfate-slurry"),
      PM.unlock_recipe("pm-calcium-sulfate-chunks"),
      PM.unlock_recipe("pm-calcium-sulfate"),
      PM.unlock_recipe("pm-calcium-sulfate-concrete"),
      PM.unlock_recipe("pm-calcium-sulfate-refined-concrete"),
    },
    prerequisites = {"pm-advanced-calcium-extraction", "pm-advanced-sulfur-extraction"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 120
    },
  },
  {
    type = "technology",
    name = "pm-RTG",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/RTG.png",
    effects =
    {
      PM.unlock_recipe("pm-RTG")
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock"},
    unit =
    {
      count = 475,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 80
    },
  },
  {
    type = "technology",
    name = "pm-effect-transmission-2",
    icon_size = 128,
    icon = "__periodic-madness__/graphics/technology/effect-transmission.png",
    effects =
    {
      PM.unlock_recipe("pm-beacon-2"),
      PM.unlock_recipe("pm-hub-beacon"),
      PM.unlock_recipe("pm-proximity-beacon")
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock", "effect-transmission"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 80
    },
  },
  {
    type = "technology",
    name = "pm-magnesium-chloride",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/magnesium-chloride.png",
    effects =
    {
      PM.unlock_recipe("pm-magnesium-carbonate"),
      PM.unlock_recipe("pm-magnesium-chloride"),
      PM.unlock_recipe("pm-advanced-filled-flux-container"),
      PM.unlock_recipe("pm-advanced-used-flux-container-filling")
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock"},
    research_trigger = 
    {
        type = "craft-item",
        item = "pm-magnesium-plate",
        count = 20,
    }
  },
  {
    type = "technology",
    name = "pm-spiderling-ISSY",
    icon_size = 256,
    icon = "__base__/graphics/technology/spidertron.png",
    effects =
    {
      PM.unlock_recipe("pm-spiderling-issy")
    },
    prerequisites = {"pm-RTG"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-strontium-fuel-rods",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/strontium-fuel-rods.png",
    effects =
    {
      PM.unlock_recipe("pm-strontium-fuel-rod")
    },
    prerequisites = {"pm-RTG", "fission-reactor-equipment"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 100
    },
  },
  {
    type = "technology",
    name = "pm-roboport-repeaters",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/roboport-repeaters.png",
    effects =
    {
      PM.unlock_recipe("pm-construction-repeater"),
      PM.unlock_recipe("pm-logistic-repeater")
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock", "pm-lithium-sulfur-battery", "effect-transmission"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 80
    },
  },
  {
    type = "technology",
    name = "pm-advanced-roboports",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-roboport-2")
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock", "pm-lithium-ion-battery"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 100
    },
  },
  {
    type = "technology",
    name = "pm-advanced-copper-tin-solder",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-solder.png",
    effects =
    {
      PM.unlock_recipe("pm-advanced-liquid-solder"),
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock"},
    unit =
    {
      count = 475,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 80
    },
  },
  {
    type = "technology",
    name = "pm-incendiary-rocketry",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-incendiary-rocket"),
    },
    prerequisites = {"explosive-rocketry", "pm-alkaline-earth-metal-pack-unlock"},
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 80
    },
  },
    {
    type = "technology",
    name = "pm-uhrlumin-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/uhrlumin-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-molten-uhrlumin-precursor-alloy"),
      PM.unlock_recipe("pm-uhrlumin-precursor-billet"),
      PM.unlock_recipe("pm-molten-uhrlumin"),
      PM.unlock_recipe("pm-uhrlumin-plate")
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock"},
    unit =
    {
      count = 475,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-coil-heater",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/coil-heater.png",
    effects =
    {
      PM.unlock_recipe("pm-coil-heater")
    },
    prerequisites = {"pm-uhrlumin-processing"},
    unit =
    {
      count = 550,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-lunar-panel-equipment",
    icon_size = 256,
    hidden = true,
    icons = util.technology_icon_constant_equipment(
    "__periodic-madness__/graphics/technology/lunar-panel-equipment.png"),
    prerequisites = {"pm-solar-panel-equipment-2", "pm-magnesium-chloride", "low-density-structure", "pm-cadmium-telluride"},
    effects =
    {
      PM.unlock_recipe("pm-solar-panel-equipment-3")
    },
    unit =
    {
      count = 550,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 120
    },
  },
  {
    type = "technology",
    name = "pm-RTG-equipment",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/RTG-equipment.png",
    effects =
    {
      PM.unlock_recipe("pm-RTG-equipment")
    },
    prerequisites = {"pm-strontium-fuel-rods"},
    unit =
    {
      count = 575,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1}
      },
      time = 120
    },
  },

--MARK: Tier 3 science
{
  type = "technology",
  name = "pm-advanced-modules",
  icon_size = 256,
  icon = "__periodic-madness__/graphics/technology/advanced-modules.png",
  effects =
  {
    PM.unlock_recipe("pm-cyclohexane-carboxaldehyde-solution"),
    PM.unlock_recipe("pm-cyclohexane-carboxaldehyde"),
    PM.unlock_recipe("pm-phenylhydrazine-solution"),
    PM.unlock_recipe("pm-phenylhydrazine"),
    PM.unlock_recipe("pm-acetic-acid"),
    PM.unlock_recipe("pm-1-3-5-oxadiazine-NON-host"),
    PM.unlock_recipe("pm-advanced-speed-module-light"),
    PM.unlock_recipe("pm-phenyllithium"),
    PM.unlock_recipe("pm-2-phenylpyridine"),
    PM.unlock_recipe("pm-iridium-trichloride"),
    PM.unlock_recipe("pm-tris-2-phenylpyridine-iridium"),
    PM.unlock_recipe("pm-advanced-efficiency-module-light"),
    PM.unlock_recipe("pm-ethyl-acetate"),
    PM.unlock_recipe("pm-ir-piq-3-acetate-solution"),
    PM.unlock_recipe("pm-ir-piq-3"),
    PM.unlock_recipe("pm-advanced-productivity-module-light")
  },
  prerequisites = {"pm-advanced-advanced-advanced-transition-metal-pack-unlock", "pm-alkaline-earth-metal-pack-unlock", "speed-module-3", "efficiency-module-3", "productivity-module-3"},
  unit =
    {
      count = 550,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
},
{
    type = "technology",
    name = "pm-speed-module-4",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/speed-module-4-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-speed-module-4")
    },
    prerequisites = {"pm-advanced-modules"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 80
    }
  },
  { --tbf i should ask the guy im basing my schedule around if he has a specific date, but the fear of the unknown keeps me moticated
    type = "technology",
    name = "pm-efficiency-module-4",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/efficiency-module-4-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-efficiency-module-4")
    },
    prerequisites = {"pm-advanced-modules"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-productivity-module-4",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/productivity-module-4-tech.png",
    effects =
    {
      PM.unlock_recipe("pm-productivity-module-4")
    },
    prerequisites = {"pm-advanced-modules"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 80
    }
  },
  {
    type = "technology",
    name = "pm-selenium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/selenium-processing.png",
    effects =
    {
      PM.unlock_recipe("pm-selenium-filtered-anode-sludge"),
      PM.unlock_recipe("pm-selenium-dioxide"),
      PM.unlock_recipe("pm-selenous-acid"),
      PM.unlock_recipe("pm-selenium-ore"),
      PM.unlock_recipe("pm-selenium-plate")
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock", "pm-advanced-advanced-advanced-transition-metal-pack-unlock"},
    unit =
    {
      count = 525,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-selenium-sulfur-battery",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/selenium-sulfur-battery.png",
    effects =
    {
      PM.unlock_recipe("pm-lead-fluoride"),
      PM.unlock_recipe("pm-selenium-sulfur-battery")
    },
    prerequisites = {"pm-selenium-processing"},
    unit =
    {
      count = 550,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-grouped-plastic-science-tier-3",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/plastic-science-tier-3.png",
    effects =
    {
      PM.unlock_recipe("pm-plastic-alkaline-earth-metal-science-pack"),
      PM.unlock_recipe("pm-plastic-tantalum-advanced-advanced-advanced-transition-metal-science-pack"),
      PM.unlock_recipe("pm-plastic-niobium-advanced-advanced-advanced-transition-metal-science-pack"),
    },
    prerequisites = {"pm-advanced-advanced-transition-metal-pack-unlock", "pm-alkaline-earth-metal-pack-unlock"},
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-selenium-battery-equipment",
    icon_size = 256,
    icons = util.technology_icon_constant_equipment("__periodic-madness__/graphics/technology/selenium-battery-equipment.png"),
    effects =
    {
      PM.unlock_recipe("pm-selenium-sulfur-battery-equipment")
    },
    prerequisites = {"pm-selenium-sulfur-battery", "processing-unit"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-noble-gas-pack-unlock",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/noble-gas-unlock.png",
    effects =
    {
        PM.unlock_recipe("pm-light-noble-gas-mixture"),
        PM.unlock_recipe("pm-heavy-noble-gas-mixture"),
        PM.unlock_recipe("pm-noble-gas-science-pack")
    },
    prerequisites = {"pm-noble-gas-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-hafnium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/hafnium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-hafnium-chunks"),
        PM.unlock_recipe("pm-hafnium-chloride"),
        PM.unlock_recipe("pm-acetone-hafnium-chloride"),
        PM.unlock_recipe("pm-impure-hafnium"),
        PM.unlock_recipe("pm-hafnium-iodide"),
        PM.unlock_recipe("pm-hafnium-ore")
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock", "pm-advanced-advanced-advanced-transition-metal-pack-unlock", "pm-iodine-processing"},
    unit =
    {
      count = 525,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-noble-gas-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/noble-gas-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-mixed-noble-gas-seperation"),
        PM.unlock_recipe("pm-helium-gas-into-industrial-noble-gas"),
        PM.unlock_recipe("pm-neon-gas-into-industrial-noble-gas"),
        PM.unlock_recipe("pm-argon-gas-into-industrial-noble-gas"),
        PM.unlock_recipe("pm-krypton-gas-into-industrial-noble-gas"),
        PM.unlock_recipe("pm-xenon-gas-into-industrial-noble-gas"),
        PM.unlock_recipe("pm-radon-gas-into-industrial-noble-gas"),
        PM.unlock_recipe("pm-neon-gas-atmospheric-voiding"),
        PM.unlock_recipe("pm-krypton-gas-atmospheric-voiding"),
        PM.unlock_recipe("pm-xenon-gas-atmospheric-voiding"),
        PM.unlock_recipe("pm-radon-gas-atmospheric-voiding"),
        PM.unlock_recipe("pm-helium-air-filter"),
        PM.unlock_recipe("pm-helium-gas"),
        PM.unlock_recipe("pm-neon-air-filter"),
        PM.unlock_recipe("pm-neon-gas"),
        PM.unlock_recipe("pm-argon-air-filter"),
        PM.unlock_recipe("pm-argon-gas"),
        PM.unlock_recipe("pm-krypton-air-filter"),
        PM.unlock_recipe("pm-krypton-gas"),
        PM.unlock_recipe("pm-xenon-air-filter"),
        PM.unlock_recipe("pm-xenon-gas"),
        PM.unlock_recipe("pm-radon-air-filter"),
        PM.unlock_recipe("pm-radon-gas"),
    },
    prerequisites = {"pm-alkaline-earth-metal-pack-unlock", "pm-advanced-advanced-advanced-transition-metal-pack-unlock"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-specialised-crystal-growing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/specialised-crystal-growing.png",
    effects =
    {
        PM.unlock_recipe("pm-ruby"),
        PM.unlock_recipe("pm-citrine"),
        PM.unlock_recipe("pm-emerald"),
        PM.unlock_recipe("pm-sapphire"),
        PM.unlock_recipe("pm-lapis-lazuli"),
        PM.unlock_recipe("pm-garnet")
    },
    prerequisites = {"pm-advanced-advanced-transition-metal-pack-unlock", "pm-alkaline-earth-metal-pack-unlock", "pm-crystal-seeding"},
    unit =
    {
      count = 550,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-modular-locomotive",
    icon_size = 256,
    icon = "__base__/graphics/technology/railway.png",
    effects =
    {
        PM.unlock_recipe("pm-modular-locomotive")
    },
    prerequisites = {"pm-selenium-sulfur-battery", "pm-advanced-electric-engine-unit", "railway"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 100
    }
  },
  {
    type = "technology",
    name = "pm-selenium-sulfur-electric-energy-accumulators",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/selenium-sulfur-battery.png",
    effects =
    {
      PM.unlock_recipe("pm-selenium-sulfur-accumulator"),
    },
    prerequisites = {"pm-selenium-sulfur-battery", "pm-lithium-sulfur-electric-energy-accumulators"},
    unit =
    {
      count = 500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1}
      },
      time = 120
    }
  },
--MARK: NB science
  {
    type = "technology",
    name = "pm-YAG-laser",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/YAG-laser.png",
    effects =
    {
        PM.unlock_recipe("pm-cut-garnet"),
        PM.unlock_recipe("pm-YAG-laser"),
        PM.unlock_recipe("pm-YAG-laser-head")
    },
    prerequisites = {"pm-noble-gas-pack-unlock", "processing-unit"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-electronic-laser-etcher",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/electronic-laser-etcher.png",
    effects =
    {
        PM.unlock_recipe("pm-electronic-laser-etcher")
    },
    prerequisites = {"pm-YAG-laser", "concrete"},
    unit =
    {
      count = 650,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-advanced-processing-unit",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-processing-unit.png",
    effects =
    {
        PM.unlock_recipe("pm-sterling-silver-wire"),
        PM.unlock_recipe("pm-tantalum-advanced-processing-breadboard"),
        PM.unlock_recipe("pm-niobium-advanced-processing-breadboard"),
        PM.unlock_recipe("pm-advanced-processing-integrated-circuits"),
        PM.unlock_recipe("pm-supercapacitor"),
        PM.unlock_recipe("pm-advanced-processing-unit")
    },
    prerequisites = {"pm-electronic-laser-etcher", "pm-sterling-silver-processing", "processing-unit", "pm-graphene-processing"},
    unit =
    {
      count = 700,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-gyroscope",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-gyroscope")
    },
    prerequisites = {"pm-advanced-processing-unit", "pm-advanced-electric-engine-unit", "low-density-structure"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-selenium-construction-robotics",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/selenium-construction-robotics.png",
    effects =
    {
        PM.unlock_recipe("pm-selenium-construction-robot")
    },
    prerequisites = {"pm-selenium-sulfur-battery", "pm-gyroscope", "pm-lithium-ion-construction-robotics"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-selenium-logistic-robotics",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/selenium-logistic-robotics.png",
    effects =
    {
        PM.unlock_recipe("pm-selenium-logistic-robot")
    },
    prerequisites = {"pm-selenium-sulfur-battery", "pm-gyroscope", "pm-lithium-ion-logistic-robotics"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-heat-shielding",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/heat-shielding.png",
    effects =
    {
        PM.unlock_recipe("pm-heat-shielding")
    },
    prerequisites = {"pm-mylar-processing", "pm-graphene-processing"},
    research_trigger =
    {
        type = "craft-item",
        item = "pm-mylar",
        count = 10
    }
  },
  {
    type = "technology",
    name = "pm-rocket-cladding-parts",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/rocket-cladding-parts.png",
    effects =
    {
        PM.unlock_recipe("pm-rocket-cladding-parts")
    },
    prerequisites = {"pm-heat-shielding", "low-density-structure", "pm-uhrlumin-processing"},
    unit =
    {
      count = 700,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-rocket-nozzle-parts",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/rocket-nozzle-parts.png",
    effects =
    {
        PM.unlock_recipe("pm-molten-C103-precursor"),
        PM.unlock_recipe("pm-tantalum-molten-C103"),
        PM.unlock_recipe("pm-niobium-molten-C103"),
        PM.unlock_recipe("pm-C103-plate"),
        PM.unlock_recipe("pm-rocket-nozzle-parts")
    },
    prerequisites = {"pm-inert-gas-metallurgy", "low-density-structure", "pm-hafnium-processing", "pm-inconel-625-processing"},
    unit =
    {
      count = 700,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-satellite",
    icon_size = 64,
    icon = "__base__/graphics/icons/satellite.png",
    effects =
    {
        PM.unlock_recipe("satellite")
    },
    prerequisites = {"rocket-silo", "pm-gyroscope", "pm-selenium-sulfur-battery", "pm-solar-energy-3"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-high-density-structure",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/high-density-structure.png",
    effects =
    {
        PM.unlock_recipe("pm-molten-yellow-high-density-structure-alloy"),
        PM.unlock_recipe("pm-molten-blue-high-density-structure-alloy"),
        PM.unlock_recipe("pm-molten-high-density-structure-mixture"),
        PM.unlock_recipe("pm-isogrid-crucible"),
        PM.unlock_recipe("pm-high-density-structure")
    },
    prerequisites = {"pm-inert-gas-metallurgy"},
    unit =
    {
      count = 650,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-sterling-silver-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/sterling-silver-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-sterling-silver-precursor-alloy"),
        PM.unlock_recipe("pm-sterling-silver-precursor-billet"),
        PM.unlock_recipe("pm-molten-sterling-silver"),
        PM.unlock_recipe("pm-sterling-silver-plate"),
    },
    prerequisites = {"pm-noble-gas-pack-unlock"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-inert-gas-metallurgy",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/inert-gas-metallurgy.png",
    effects =
    {
        PM.unlock_recipe("pm-inert-molten-uhrlumin-precursor-alloy"),
        PM.unlock_recipe("pm-inert-inconel-625-precursor-alloy"),
        PM.unlock_recipe("pm-inert-industrial-grade-silicon-ore")
    },
    prerequisites = {"pm-noble-gas-pack-unlock"},
    unit =
    {
      count = 650,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-advanced-mining-drill-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/mining-drill-2.png",
    effects =
    {
        PM.unlock_recipe("pm-electric-mining-drill-3")
    },
    prerequisites = {"pm-high-density-structure", "pm-advanced-processing-unit", "pm-advanced-mining-drill-1"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-logistics-5",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/logistics-5.png",
    effects =
    {
        PM.unlock_recipe("pm-high-density-transport-belt"),
        PM.unlock_recipe("pm-high-density-underground-belt"),
        PM.unlock_recipe("pm-high-density-splitter")
    },
    prerequisites = {"pm-high-density-structure", "pm-advanced-processing-unit", "pm-advanced-electric-engine-unit", "pm-mylar-processing", "pm-logistics-4"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 160
    }
  },
  {
    type = "technology",
    name = "pm-selenium-battery-mk2-equipment",
    icon_size = 256,
    icons = util.technology_icon_constant_equipment("__periodic-madness__/graphics/technology/selenium-battery-mk2-equipment.png"),
    effects =
    {
      PM.unlock_recipe("pm-selenium-sulfur-battery-mk2-equipment")
    },
    prerequisites = {"pm-selenium-battery-equipment", "pm-advanced-processing-unit", "pm-advanced-modules"},
    unit =
    {
      count = 750,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-speed-module-5",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/speed-module-5-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-speed-module-5")
    },
    prerequisites = {"pm-speed-module-4", "pm-advanced-processing-unit"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-efficiency-module-5",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/efficiency-module-5-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-efficiency-module-5")
    },
    prerequisites = {"pm-efficiency-module-4", "pm-advanced-processing-unit"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-productivity-module-5",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/productivity-module-5-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-productivity-module-5")
    },
    prerequisites = {"pm-productivity-module-4", "pm-advanced-processing-unit"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-mylar-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/mylar-plastic-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-cobalt-manganese-bromide-catalyst"),
        PM.unlock_recipe("pm-xylene-naptha-cracking"),
        PM.unlock_recipe("pm-terephthaltic-acid"),
        PM.unlock_recipe("pm-dimethyl-terephthalate"),
        PM.unlock_recipe("pm-polyethylene-terephthalate"),
        PM.unlock_recipe("pm-mylar")
    },
    prerequisites = {"pm-noble-gas-pack-unlock", "pm-bromine-processing"},
    unit =
    {
      count = 625,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-graphene-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/graphene-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-silicon-carbide"),
        PM.unlock_recipe("pm-graphite"),
        PM.unlock_recipe("pm-graphene"),
    },
    prerequisites = {"pm-noble-gas-pack-unlock", "pm-bromine-processing"},
    unit =
    {
      count = 620,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-atmospheric-condenser-2",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/atmospheric-condenser-2.png",
    effects =
    {
        PM.unlock_recipe("pm-atmospheric-condenser-2")
    },
    prerequisites = {"pm-high-density-structure", "pm-advanced-processing-unit"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-advanced-science-production",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-science-production.png",
    effects =
    {
        PM.unlock_recipe("pm-liquid-transition-metal-science"),
        PM.unlock_recipe("pm-liquid-advanced-transition-metal-science"),
        PM.unlock_recipe("pm-liquid-advanced-advanced-transition-metal-science"),
        PM.unlock_recipe("pm-liquid-reactive-non-metal-science"),
        PM.unlock_recipe("pm-liquid-post-transition-metal-science"),
        PM.unlock_recipe("pm-liquid-alkali-metal-science"),
        PM.unlock_recipe("pm-liquid-metalloid-science"),
        PM.unlock_recipe("pm-liquid-alkaline-earth-metal-science"),
        PM.unlock_recipe("pm-liquid-advanced-advanced-advanced-transition-metal-science"),
        PM.unlock_recipe("pm-liquid-noble-gas-science"),
        PM.unlock_recipe("pm-liquid-transition-metal-science-bottling"),
        PM.unlock_recipe("pm-liquid-advanced-transition-metal-science-bottling"),
        PM.unlock_recipe("pm-liquid-advanced-advanced-transition-metal-science-bottling"),
        PM.unlock_recipe("pm-liquid-reactive-non-metal-science-bottling"),
        PM.unlock_recipe("pm-liquid-post-transition-metal-science-bottling"),
        PM.unlock_recipe("pm-liquid-alkali-metal-science-bottling"),
        PM.unlock_recipe("pm-liquid-metalloid-science-bottling"),
        PM.unlock_recipe("pm-liquid-alkaline-earth-metal-science-bottling"),
        PM.unlock_recipe("pm-liquid-advanced-advanced-advanced-transition-metal-science-bottling"),
        PM.unlock_recipe("pm-liquid-noble-gas-science-bottling"),
        PM.unlock_recipe("pm-liquid-science-plant")
    },
    prerequisites = {"pm-advanced-processing-unit", "pm-high-density-structure"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 160
    }
  },
  {
    type = "technology",
    name = "pm-research-supercluster",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/research-supercluster.png",
    effects =
    {
        PM.unlock_recipe("pm-biomechanical-cortex"),
        PM.unlock_recipe("pm-research-supercluster")
    },
    prerequisites = {"pm-advanced-processing-unit", "pm-high-density-structure", "pm-bio-laboratory"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 160
    }
  },
  {
    type = "technology",
    name = "pm-lanthanide-science-pack",
    icon_size = 256,
    icon = "__base__/graphics/technology/space-science-pack.png",
    effects =
    {
        PM.unlock_recipe("pm-liquid-lanthanide-science"),
        PM.unlock_recipe("pm-liquid-lanthanide-science-bottling")
    },
    prerequisites = {"pm-advanced-science-production", "pm-research-supercluster", "pm-cerium-processing", "pm-praseodymium-processing", "pm-neodymium-processing", "pm-promethium-processing", "pm-samarium-processing", "pm-europium-processing", "pm-gadolinium-processing", "pm-terbium-processing", "pm-dysprosium-processing", "pm-holmium-processing", "pm-erbium-processing", "pm-thulium-processing", "pm-ytterbium-processing", "pm-lutetium-processing"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 180
    }
  },
  {
    type = "technology",
    name = "pm-drilling-fluid",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/fluids/drilling-fluid.png",
    effects =
    {
        {
            type = "mining-with-fluid",
            modifier = true,
        },
        PM.unlock_recipe("pm-drilling-fluid")
    },
    prerequisites = {"pm-graphene-processing"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 180
    }
  },
  {
    type = "technology",
    name = "pm-monazite-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/monazite-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-ferrite-magnet"),
        PM.unlock_recipe("pm-monazite-chunks"),
        PM.unlock_recipe("pm-crushed-monazite"),
        PM.unlock_recipe("pm-low-seperated-monazite"),
        PM.unlock_recipe("pm-medium-seperated-monazite"),
        PM.unlock_recipe("pm-high-seperated-monazite"),
        PM.unlock_recipe("pm-pure-monazite"),
    },
    prerequisites = {"pm-drilling-fluid"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 180
    }
  },
  {
    type = "technology",
    name = "pm-bastnasite-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/bastnasite-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-pure-bastnasite"),
        PM.unlock_recipe("pm-leached-bastnasite"),
        PM.unlock_recipe("pm-roasted-bastnasite")
    },
    prerequisites = {"pm-drilling-fluid"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 180
    }
  },
  {
    type = "technology",
    name = "pm-cerium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/cerium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-bastnasite-ce"),
        PM.unlock_recipe("pm-cerium-dioxide"),
        PM.unlock_recipe("pm-cerium"),
        PM.unlock_recipe("pm-cerium-plate")
    },
    prerequisites = {"pm-bastnasite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-praseodymium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/praseodymium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-ammonium-nitrate"),
        PM.unlock_recipe("pm-mixed-praseodymium-deposit"),
        PM.unlock_recipe("pm-mixed-praseodymium-deposit-seperation"),
        PM.unlock_recipe("pm-75-to-pure-praseodymium-deposit"),
        PM.unlock_recipe("pm-50-to-75-praseodymium-deposit"),
        PM.unlock_recipe("pm-25-to-50-praseodymium-deposit"),
        PM.unlock_recipe("pm-praseodymium"),
    },
    prerequisites = {"pm-bastnasite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-neodymium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/neodymium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-neodymium-frothing"),
        PM.unlock_recipe("pm-neodymium-concentrate"),
        PM.unlock_recipe("pm-neodymium-oxide"),
        PM.unlock_recipe("pm-molten-neodymium"),
        PM.unlock_recipe("pm-neodymium-plate"),
        PM.unlock_recipe("pm-neodymium-tailings-looping")
    },
    prerequisites = {"pm-bastnasite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-promethium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/promethium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-neodymium-146"),
        PM.unlock_recipe("pm-neodymium-147"),
        PM.unlock_recipe("pm-promethium-147")
    },
    prerequisites = {"pm-bastnasite-processing", "pm-decay-inators"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-samarium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/samarium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-mixed-samarium-deposit"),
        PM.unlock_recipe("pm-mixed-samarium-deposit-seperation"),
        PM.unlock_recipe("pm-medium-seperated-samarium-deposit"),
        PM.unlock_recipe("pm-highly-seperated-samarium-deposit"),
        PM.unlock_recipe("pm-samarium-oxide"),
        PM.unlock_recipe("pm-samarium"),
    },
    prerequisites = {"pm-bastnasite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-europium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/europium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-europium-trioxide-concentrate"),
        PM.unlock_recipe("pm-europium-trioxide"),
        PM.unlock_recipe("pm-zinc-amalgam"),
        PM.unlock_recipe("pm-molten-europium-chloride"),
        PM.unlock_recipe("pm-europium")
    },
    prerequisites = {"pm-bastnasite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-gadolinium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/gadolinium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-gadolinium-nitrate"),
        PM.unlock_recipe("pm-molten-gadolinium-chloride"),
        PM.unlock_recipe("pm-gadolinium-sponge"),
        PM.unlock_recipe("pm-gadolinium")
    },
    prerequisites = {"pm-monazite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-terbium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/terbium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-o-phenylenediamine"),
        PM.unlock_recipe("pm-1-10-phenanthroline"),
        PM.unlock_recipe("pm-terbium-salts"),
        PM.unlock_recipe("pm-terbium-salt-seperation"),
        PM.unlock_recipe("pm-terbium-chloride-to-impure-terbium"),
        PM.unlock_recipe("pm-terbium-bromide-to-impure-terbium"),
        PM.unlock_recipe("pm-terbium-hydride-to-impure-terbium"),
        PM.unlock_recipe("pm-terbium-sulfate-to-impure-terbium"),
        PM.unlock_recipe("pm-terbium-fluoride"),
        PM.unlock_recipe("pm-terbium"),
    },
    prerequisites = {"pm-monazite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-dysprosium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/dysprosium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-tantalum-dysprosium-crucible"),
        PM.unlock_recipe("pm-xenotime"),
        PM.unlock_recipe("pm-dysprosium-concentrate"),
        PM.unlock_recipe("pm-dysprosium-fluoride"),
        PM.unlock_recipe("pm-unprocessed-dysprosium"),
        PM.unlock_recipe("pm-molten-dysprosium"),
        PM.unlock_recipe("pm-cooled-dysprosium"),
        PM.unlock_recipe("pm-dysprosium-plate")
    },
    prerequisites = {"pm-monazite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-holmium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/holmium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-monazite-sand"),
        PM.unlock_recipe("pm-monazite-sand-seperation"),
        PM.unlock_recipe("pm-washed-monazite-sand"),
        PM.unlock_recipe("pm-washed-monazite-sand-seperation"),
        PM.unlock_recipe("pm-holmium-enriched-monazite-sand"),
        PM.unlock_recipe("pm-holmium-enriched-monazite-sand-seperation"),
        PM.unlock_recipe("pm-holmium-from-holmium-fluoride"),
        PM.unlock_recipe("pm-holmium-from-holmium-chloride"),
        PM.unlock_recipe("pm-holmium-plate")
    },
    prerequisites = {"pm-monazite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-erbium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/erbium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-o-phenylenediamine"),
        PM.unlock_recipe("pm-1-10-phenanthroline"),
        PM.unlock_recipe("pm-euxenite"),
        PM.unlock_recipe("pm-erbium-salts"),
        PM.unlock_recipe("pm-erbium-salt-seperation"),
        PM.unlock_recipe("pm-erbium-oxide-to-impure-erbium"),
        PM.unlock_recipe("pm-erbium-bromide-to-impure-erbium"),
        PM.unlock_recipe("pm-erbium-iodide-to-impure-erbium"),
        PM.unlock_recipe("pm-erbium-fluoride"),
        PM.unlock_recipe("pm-molten-erbium"),
        PM.unlock_recipe("pm-erbium-plate"),
        PM.unlock_recipe("pm-erbium-cooling-plating")
    },
    prerequisites = {"pm-monazite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-thulium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/thulium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-monazite-sand"),
        PM.unlock_recipe("pm-rhenium-platinum-thulium-centrifuging"),
        PM.unlock_recipe("pm-yttrium-thulium-centrifuging"),
        PM.unlock_recipe("pm-cobalt-thulium-centrifuging"),
        PM.unlock_recipe("pm-vanadium-thulium-centrifuging"),
    },
    prerequisites = {"pm-monazite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-ytterbium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/ytterbium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-o-phenylenediamine"),
        PM.unlock_recipe("pm-1-10-phenanthroline"),
        PM.unlock_recipe("pm-ytterbium-solution"),
        PM.unlock_recipe("pm-ytterbium-solution-seperation"),
        PM.unlock_recipe("pm-low-ytterbium-mixture-seperation"),
        PM.unlock_recipe("pm-high-ytterbium-mixture-seperation"),
        PM.unlock_recipe("pm-ytterbium-vapour"),
        PM.unlock_recipe("pm-ytterbium-plate")
    },
    prerequisites = {"pm-monazite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },
  {
    type = "technology",
    name = "pm-lutetium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/lutetium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-trace-lutetium"),
        PM.unlock_recipe("pm-lutetium-powder"),
        PM.unlock_recipe("pm-lutetium-salts"),
        PM.unlock_recipe("pm-lutetium-salt-seperation"),
        PM.unlock_recipe("pm-low-lutetium-mixture-seperation"),
        PM.unlock_recipe("pm-high-lutetium-mixture-seperation"),
        PM.unlock_recipe("pm-lutetium")
    },
    prerequisites = {"pm-monazite-processing"},
    unit =
    {
      count = 600,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1}
      },
      time = 120
    }
  },

--MARK: Space science
  {
    type = "technology",
    name = "pm-liquid-rocket-fuel",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/liquid-rocket-fuel.png",
    effects =
    {
        PM.unlock_recipe("pm-ruthenium-sulfide"),
        PM.unlock_recipe("pm-high-sulfur-refined-kerosene"),
        PM.unlock_recipe("pm-medium-sulfur-refined-kerosene"),
        PM.unlock_recipe("pm-low-sulfur-refined-kerosene"),
        PM.unlock_recipe("pm-RP-1"),
        PM.unlock_recipe("pm-liquid-rocket-fuel-tank"),
        PM.unlock_recipe("pm-nitrogen-dioxide"),
        PM.unlock_recipe("pm-dinitrogen-tetroxide"),
        PM.unlock_recipe("pm-liquid-rocket-oxidiser-tank"),
        PM.unlock_recipe("pm-liquid-fuel-rocket-part")
    },
    prerequisites = {"space-science-pack"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 140
    }
  },
  {
    type = "technology",
    name = "pm-space-processing-units",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/space-processing-unit.png",
    effects =
    {
        PM.unlock_recipe("pm-silicon-on-sapphire"),
        PM.unlock_recipe("pm-space-hardened-shielding"),
        PM.unlock_recipe("pm-space-processing-unit"),
        PM.unlock_recipe("pm-space-processing-unit-rocket-control-unit")
    },
    prerequisites = {"space-science-pack"},
    unit =
    {
      count = 800,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 160
    }
  },

--anything behind this line should take double of TM/ATM/AATM science
  --[[{
    type = "technology",
    name = "pm-asteroid-mining",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-asteroid-piledriver")
    },
    prerequisites = {"pm-space-processing-units", "pm-high-density-structure", "pm-advanced-LDS-production", "pm-advanced-YAG-lasers"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 240
    }
  },--]]
  {
    type = "technology",
    name = "pm-beamcons",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/beamcons.png",
    effects =
    {
        PM.unlock_recipe("pm-speed-beamcon-satellite"),
        PM.unlock_recipe("pm-efficiency-beamcon-satellite")
    },
    prerequisites = {"pm-speed-module-6", "pm-efficiency-module-6", "pm-advanced-LDS-production", "pm-travelling-wave-erbium-amplifier-tubes", "pm-advanced-YAG-lasers"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 240
    }
  },
  {
    type = "technology",
    name = "pm-reusable-rocket-parts",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/reusable-rocket-parts.png",
    effects =
    {
        PM.unlock_recipe("pm-reusable-rocket-guidance-unit"),
        PM.unlock_recipe("pm-reusable-rocket-part-unpacking"),
    },
    prerequisites = {"pm-advanced-LDS-production", "space-science-pack", "pm-travelling-wave-erbium-amplifier-tubes"},
    unit =
    {
      count = 900,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-liquid-oxygen-oxidiser",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/liquid-oxygen-oxidiser.png",
    effects =
    {
        PM.unlock_recipe("pm-liquid-oxygen-rocket-oxidiser-tank")
    },
    prerequisites = {"pm-liquid-rocket-fuel", "pm-liquid-gasses"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 220
    }
  },
  {
    type = "technology",
    name = "pm-interplanetary-satellite",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/interplanetary-satellite.png",
    effects =
    {
        PM.unlock_recipe("pm-ion-thruster-fuel-tank"),
        PM.unlock_recipe("pm-ion-thruster"),
        PM.unlock_recipe("pm-interplanetary-satellite")
    },
    prerequisites = {"pm-travelling-wave-erbium-amplifier-tubes", "pm-space-processing-units"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 240
    }
  },
  {
    type = "technology",
    name = "pm-deep-space-satellite",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/deep-space-satellite.png",
    effects =
    {
        PM.unlock_recipe("pm-nuclear-thruster"),
        PM.unlock_recipe("pm-deep-space-satellite")
    },
    prerequisites = {"pm-interplanetary-satellite", "pm-hypercooled-liquid-gasses"},
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 360
    }
  },
  {
    type = "technology",
    name = "pm-space-solar-energy",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
    },
    prerequisites = {"pm-travelling-wave-erbium-amplifier-tubes", "pm-space-processing-units"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 240
    }
  },
  {
    type = "technology",
    name = "pm-space-lunar-energy",
    icon_size = 64,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
    },
    prerequisites = {"pm-actinide-science-pack", "pm-space-solar-energy"},
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"space-science-pack", 1}
      },
      time = 330
    }
  },

--MARK: LA science
  {
    type = "technology",
    name = "pm-speed-module-6",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/speed-module-6-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-YInMn-blue"),
        PM.unlock_recipe("pm-speed-module-6")
    },
    prerequisites = {"pm-speed-module-5", "pm-space-processing-units", "pm-lanthanide-science-pack"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 240
    }
  },
  {
    type = "technology",
    name = "pm-efficiency-module-6",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/efficiency-module-6-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-phthalo-green"),
        PM.unlock_recipe("pm-efficiency-module-6")
    },
    prerequisites = {"pm-efficiency-module-5", "pm-space-processing-units", "pm-lanthanide-science-pack"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 240
    }
  },
  {
    type = "technology",
    name = "pm-productivity-module-6",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/productivity-module-6-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-cerium-sulfide-red"),
        PM.unlock_recipe("pm-productivity-module-6")
    },
    prerequisites = {"pm-productivity-module-5", "pm-space-processing-units", "pm-lanthanide-science-pack"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 240
    }
  },
  {
    type = "technology",
    name = "pm-advanced-YAG-lasers",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-YAG-laser.png",
    effects =
    {
        PM.unlock_recipe("pm-advanced-YAG-laser"),
        PM.unlock_recipe("pm-advanced-YAG-laser-head")
    },
    prerequisites = {"pm-lanthanide-science-pack"},
    unit =
    {
      count = 900,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-scandium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/scandium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-thortveitite"),
        PM.unlock_recipe("pm-scandium-trioxide"),
        PM.unlock_recipe("pm-scandium-fluoride"),
        PM.unlock_recipe("pm-scandium"),
        PM.unlock_recipe("pm-scandium-oxide")
    },
    prerequisites = {"pm-lanthanide-science-pack"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 180
    }
  },
  {
    type = "technology",
    name = "pm-advanced-magnets",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-magnets.png",
    effects =
    {
        PM.unlock_recipe("pm-molten-neodymium-magnet-alloy"),
        PM.unlock_recipe("pm-cooled-neodymium-magnet-block"),
        PM.unlock_recipe("pm-neodymium-magnet-block"),
        PM.unlock_recipe("pm-neodymium-magnet"),
        PM.unlock_recipe("pm-neodymium-low-seperated-monazite"),
        PM.unlock_recipe("pm-neodymium-high-seperated-monazite"),
        PM.unlock_recipe("pm-neodymium-pure-monazite")
    },
    prerequisites = {"pm-lanthanide-science-pack"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 180
    }
  },
  {
    type = "technology",
    name = "pm-thorium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/thorium-processing.png",
    effects =
    {
        PM.unlock_recipe("pm-thorium-cast-iron-vessel"),
        PM.unlock_recipe("pm-phosphoryl-chloride"),
        PM.unlock_recipe("pm-tributyl-phosphate"),
        PM.unlock_recipe("pm-fine-monazite-sand"),
        PM.unlock_recipe("pm-thorium-filtered-concentrate"),
        PM.unlock_recipe("pm-thorium-filter-cake"),
        PM.unlock_recipe("pm-thorium-precipitate"),
        PM.unlock_recipe("pm-trace-thorium"),
        PM.unlock_recipe("pm-thorium-232"),
        PM.unlock_recipe("pm-thorium-233"),
        PM.unlock_recipe("pm-liquid-thorium-fluoride"),
        PM.unlock_recipe("pm-liquid-thorium-fluoride-waste-seperation"),
        PM.unlock_recipe("pm-protactinium-233"),
        PM.unlock_recipe("pm-uranium-233"),
        PM.unlock_recipe("pm-molten-salt-thorium-reactor"),
        PM.unlock_recipe("pm-uranium-233-reactor"),
        PM.unlock_recipe("pm-heat-pipe-4"),
    },
    prerequisites = {"pm-advanced-magnets", "pm-decay-inators"},
    research_trigger =
    {
        type = "craft-item",
        item = "pm-trace-thorium",
        amount = 20
    }
  },
  {
    type = "technology",
    name = "pm-advanced-yttrium-extraction",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-yttrium-extraction.png",
    effects =
    {
        PM.unlock_recipe("pm-pure-bastnasite-crushing")
    },
    prerequisites = {"pm-lanthanide-science-pack"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 180
    }
  },
  {
    type = "technology",
    name = "pm-advanced-LDS-production",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/advanced-low-density-structure-production.png",
    effects =
    {
        PM.unlock_recipe("pm-molten-red-low-density-structure-alloy"),
        PM.unlock_recipe("pm-molten-green-low-density-structure-alloy"),
        PM.unlock_recipe("pm-molten-low-density-structure-mixture"),
        PM.unlock_recipe("pm-molten-low-density-structure")
    },
    prerequisites = {"pm-scandium-processing"},
    unit =
    {
      count = 900,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-pennyjim-neodymium-146-enrichment-process",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/pennyjim-neodymium-146-enrichment-process.png",
    effects =
    {
        PM.unlock_recipe("pm-pennyjim-neodymium-146-enrichment-process")
    },
    prerequisites = {"pm-lanthanide-science-pack", "pm-astatine-processing"},
    research_trigger =
    {
        type = "craft-item",
        item = "pm-neodymium-146",
        count = 100
    }
  },
  {
    type = "technology",
    name = "pm-akip-neodymium-147-enrichment-process",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/akip-neodymium-147-enrichment-process.png",
    effects =
    {
        PM.unlock_recipe("pm-akip-neodymium-147-enrichment-process")
    },
    prerequisites = {"pm-pennyjim-neodymium-146-enrichment-process"},
    research_trigger =
    {
        type = "craft-item",
        item = "pm-neodymium-147",
        count = 200
    }
  },
  {
    type = "technology",
    name = "pm-promethium-module-lights",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/promethium-module-lights.png",
    effects =
    {
        PM.unlock_recipe("pm-promethium-module-speed-light"),
        PM.unlock_recipe("pm-promethium-module-efficiency-light"),
        PM.unlock_recipe("pm-promethium-module-productivity-light"),
        PM.unlock_recipe("pm-promethium-advanced-speed-module-light"),
        PM.unlock_recipe("pm-promethium-advanced-efficiency-module-light"),
        PM.unlock_recipe("pm-promethium-advanced-productivity-module-light"),
    },
    prerequisites = {"pm-lanthanide-science-pack", "pm-advanced-modules"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 180
    }
  },
  {
    type = "technology",
    name = "pm-travelling-wave-erbium-amplifier-tubes",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/travelling-wave-erbium-amplifier-tubes.png",
    effects =
    {
        PM.unlock_recipe("pm-erbium-doped-fiberglass"),
        PM.unlock_recipe("pm-travelling-wave-erbium-amplifier-tube")
    },
    prerequisites = {"pm-lanthanide-science-pack", "effect-transmission"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 180
    }
  },
  {
    type = "technology",
    name = "pm-cryocooling",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/cryocooling.png",
    effects =
    {
        PM.modify_recipe_productivity("pm-coolant", 0.25),
        PM.modify_recipe_productivity("pm-light-coolant", 0.25),
        PM.unlock_recipe("pm-cryogenic-plant"),
        PM.unlock_recipe("pm-copper-heat-pump"),
        PM.unlock_recipe("pm-aluminium-heat-pump"),
        PM.unlock_recipe("pm-tungsten-heat-pump"),
        PM.unlock_recipe("pm-molybdenum-heat-pump"),
        PM.unlock_recipe("pm-gold-heat-pump"),
        PM.unlock_recipe("pm-inconel-625-heat-pump"),
    },
    prerequisites = {"pm-lanthanide-science-pack"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-liquid-gasses",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/liquid-gasses.png",
    effects =
    {
        PM.unlock_recipe("pm-liquid-oxygen"),
        PM.unlock_recipe("pm-liquid-oxygen-scandium-oxide"),
        PM.unlock_recipe("pm-liquid-nitrogen"),
        PM.unlock_recipe("pm-liquid-nitrogen-terbium-salts"),
        PM.unlock_recipe("pm-liquid-chlorine"),
        PM.unlock_recipe("pm-liquid-chlorine-heavily-seperated-anode-mud")
    },
    prerequisites = {"pm-cryocooling"},
    unit =
    {
      count = 900,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-superconductors",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/superconductors.png",
    effects =
    {
        PM.unlock_recipe("pm-ReBCO-mixture"),
        PM.unlock_recipe("pm-molten-ReBCO-precursor-alloy"),
        PM.unlock_recipe("pm-ReBCO-precursor-billet"),
        PM.unlock_recipe("pm-molten-ReBCO"),
        PM.unlock_recipe("pm-ReBCO"),
        PM.unlock_recipe("pm-superconducting-ReBCO")
    },
    prerequisites = {"pm-hypercoolant"},
    unit =
    {
      count = 900,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-electric-energy-distribution-3",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/electric-energy-distribution-3.png",
    effects =
    {
        PM.unlock_recipe("pm-superconductive-substation")
    },
    prerequisites = {"pm-superconductors", "electric-energy-distribution-2"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 240
    }
  },
  {
    type = "technology",
    name = "pm-actinide-science-pack",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/actinide-science-pack.png",
    effects =
    {
        PM.unlock_recipe("pm-liquid-actinide-science"),
        PM.unlock_recipe("pm-liquid-actinide-science-bottling")
    },
    prerequisites = {"pm-thorium-processing", "pm-protactinium-processing", "pm-uranium-processing", "pm-neptunium-processing", "pm-plutonium-processing", "pm-americium-processing", "pm-curium-processing", "pm-berkelium-processing", "pm-californium-processing", "pm-einsteinium-processing", "pm-fermium-processing", "pm-mendelevium-processing", "pm-nobelium-processing", "pm-lawrencium-processing"},
    unit = 
    {
      count = 1000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 240
    }
  },
  {
    type = "technology",
    name = "pm-actinium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-unsorted-actinium"),
        PM.unlock_recipe("pm-fissile-actinium-deposit"),
        PM.unlock_recipe("pm-light-actinium-deposit"),
        PM.unlock_recipe("pm-heavy-actinium-deposit")
    },
    prerequisites = {"pm-advanced-magnets"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-protactinium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-mixed-protactinium-salts"),
        PM.unlock_recipe("pm-mixed-protactinium-salts-seperation"),
        PM.unlock_recipe("pm-protactinium-chloride-to-fluoride"),
        PM.unlock_recipe("pm-protactinium-terbate-to-oxide"),
        PM.unlock_recipe("pm-protactinium-oxide-to-fluoride"),
        PM.unlock_recipe("pm-protactinium-231"),
    },
    prerequisites = {"pm-actinium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-uranium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-uranium-deposit-seperation"),
        PM.unlock_recipe("pm-uraninite-to-uranium-ore"),
        PM.unlock_recipe("pm-carnotite-to-uranium-ore"),
        PM.unlock_recipe("pm-autunite-to-uranium-ore"),
        PM.unlock_recipe("pm-coffinite-to-uranium-ore"),
        PM.unlock_recipe("pm-uranium-powder"),
        PM.unlock_recipe("pm-fine-uranium-powder"),
        PM.unlock_recipe("pm-yellowcake"),
        PM.unlock_recipe("pm-purified-uranium-oxide"),
        PM.unlock_recipe("pm-uranium-hexafluoride"),
        PM.unlock_recipe("pm-low-purity-uranium-hexafluoride-centrifuging"),
        PM.unlock_recipe("pm-sodium-diuranate-seperation")
    },
    prerequisites = {"pm-actinium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-neptunium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {

    },
    prerequisites = {"pm-uranium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-plutonium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-uranium-239"),
        PM.unlock_recipe("pm-neptunium-239"),
        PM.unlock_recipe("pm-mixed-plutonium-239"),
        PM.unlock_recipe("pm-plutonium-239")
    },
    prerequisites = {"pm-uranium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-americium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-plutonium-241"),
        PM.unlock_recipe("pm-mixed-americium-241"),
        PM.unlock_recipe("pm-americium-241")
    },
    prerequisites = {"pm-plutonium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-curium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {

    },
    prerequisites = {"pm-americium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-berkelium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {

    },
    prerequisites = {"pm-uranium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-californium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {

    },
    prerequisites = {"pm-berkelium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-einsteinium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {

    },
    prerequisites = {"pm-actinium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-fermium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {

    },
    prerequisites = {"pm-actinium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-mendelevium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {

    },
    prerequisites = {"pm-actinium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-nobelium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {

    },
    prerequisites = {"pm-actinium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-lawrencium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {

    },
    prerequisites = {"pm-actinium-processing"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },
  {
    type = "technology",
    name = "pm-thorium-fuel-rods",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/thorium-fuel-rods.png",
    effects =
    {
        PM.unlock_recipe("pm-thorium-fuel-rod")
    },
    prerequisites = {"pm-thorium-processing", "pm-strontium-fuel-rods"},
    unit =
    {
      count = 950,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 220
    }
  },
  {
    type = "technology",
    name = "pm-molten-metal-mixing-3",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/intermediate-casting.png",
    effects =
    {
    },
    prerequisites = {"pm-molten-metal-mixing-2", "pm-lanthanide-science-pack"},
    unit =
      {
        count = 900,
        ingredients =
        {
          {"automation-science-pack", 2},
          {"logistic-science-pack", 2},
          {"pm-advanced-advanced-transition-metal-science-pack", 2},
          {"chemical-science-pack", 1},
          {"pm-post-transition-metal-science-pack", 1},
          {"pm-alkali-metal-science-pack", 1},
          {"pm-metalloid-science-pack", 1},
          {"pm-alkaline-earth-metal-science-pack", 1},
          {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
          {"pm-noble-gas-science-pack", 1},
          {"pm-lanthanide-science-pack", 1}
        },
        time = 180
      }
  },
  {
    type = "technology",
    name = "pm-hypercoolant",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/liquid-gasses.png",
    effects =
    {
        PM.unlock_recipe("pm-silver-droplets"),
        PM.unlock_recipe("pm-coolant-nanoparticles"),
        PM.unlock_recipe("pm-nitrogen-hypercoolant"),
        PM.unlock_recipe("pm-hypercoolant-graphene"),
        PM.unlock_recipe("pm-hypercoolant-75-to-pure-praseodymium-deposit"),
        PM.unlock_recipe("pm-hypercoolant-50-to-75-praseodymium-deposit"),
        PM.unlock_recipe("pm-hypercoolant-25-to-50-praseodymium-deposit"),
        PM.unlock_recipe("pm-hypercoolant-erbium-salts")
    },
    prerequisites = {"pm-liquid-gasses"},
    unit =
    {
      count = 850,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-post-transition-metal-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1}
      },
      time = 200
    }
  },

--MARK: AC science
  {
    type = "technology",
    name = "pm-heullserloch-alloy-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-molten-cyan-heullserloch-alloy"),
        PM.unlock_recipe("pm-molten-yellow-heullserloch-alloy"),
        PM.unlock_recipe("pm-molten-magenta-heullserloch-alloy"),
        PM.unlock_recipe("pm-molten-black-heullserloch-alloy"),
        PM.unlock_recipe("pm-molten-bright-heullserloch-mixture"),
        PM.unlock_recipe("pm-molten-dark-heullserloch-mixture"),
        PM.unlock_recipe("pm-molten-heullserloch-alloy-precursor"),
        PM.unlock_recipe("pm-heullserloch-alloy-precursor-scrap-seperation"),
        PM.unlock_recipe("pm-cooled-heullserloch-magnet-block"),
        PM.unlock_recipe("pm-heullserloch-magnet-block"),
        PM.unlock_recipe("pm-heullserloch-magnet"),
    },
    prerequisites = {"pm-actinide-science-pack"},
    unit =
    {
      count = 1250,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1}
      },
      time = 300
    }
  },
  {
    type = "technology",
    name = "pm-particle-accelerator-section-production",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/particle-accelerator-section-production.png",
    effects =
    {
        PM.unlock_recipe("pm-particle-accelerator-section")
    },
    prerequisites = {"pm-superconductors", "pm-heullserloch-alloy-processing", "pm-hypercooled-liquid-gasses"},
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1}
      },
      time = 330
    }
  },
  {
    type = "technology",
    name = "pm-omnireactor",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-omnireactor")
    },
    prerequisites = {"pm-liquid-gasses", "pm-actinide-science-pack"},
    unit =
    {
      count = 2000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1}
      },
      time = 330
    }
  },
  {
    type = "technology",
    name = "pm-gamma-ray-effect-transmission",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-cobalt-magneto-orbital-trap"),
        PM.unlock_recipe("pm-cobalt-isotope-centrifuging"),
        PM.unlock_recipe("pm-cobalt-60-container"),
        PM.unlock_recipe("pm-cobalt-60")
    },
    prerequisites = {"pm-industrial-nuclear-reactor", "pm-effect-transmission-2", "pm-travelling-wave-erbium-amplifier-tubes", "pm-productivity-module-6"},
    unit =
    {
      count = 2000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1}
      },
      time = 360
    }
  },
  {
    type = "technology",
    name = "pm-actinide-fuel-rods",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/actinide-fuel-rods.png",
    effects =
    {

    },
    prerequisites = {"pm-omnireactor", "pm-thorium-fuel-rods"},
    unit =
    {
      count = 1750,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1}
      },
      time = 300
    }
  },
  {
    type = "technology",
    name = "pm-8-particle-accelerator",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-fluorine-18"),
        PM.unlock_recipe("pm-oxygen-18"),
        PM.unlock_recipe("pm-seaborgium-263")
    },
    prerequisites = {"pm-particle-accelerator-section-production"},
    unit =
    {
      count = 2000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
      },
      time = 360
    }
  },
  {
    type = "technology",
    name = "pm-particle-accelerator-nuclear-waste-recycling",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        
    },
    prerequisites = {"pm-8-particle-accelerator"},
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
      },
      time = 330
    }
  },
  {
    type = "technology",
    name = "pm-hypercooled-liquid-gasses",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/hypercooled-liquid-gasses.png",
    effects =
    {
        PM.unlock_recipe("pm-liquid-hydrogen"),
        PM.unlock_recipe("pm-hydrogen-hypercoolant"),
        PM.unlock_recipe("pm-helium-isotope-crystallisation"),
        PM.unlock_recipe("pm-liquid-helium"),
        PM.unlock_recipe("pm-helium-hypercoolant")
    },
    prerequisites = {"pm-hypercoolant", "pm-actinide-science-pack"},
    unit =
    {
      count = 1500,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
      },
      time = 300
    }
  },
  {
    type = "technology",
    name = "pm-industrial-nuclear-reactor",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/hypercooled-liquid-gasses.png",
    effects =
    {
        PM.unlock_recipe("pm-polonium-mixed-oxide-fuel"),
        PM.unlock_recipe("pm-thorium-mixed-oxide-fuel"),
        PM.unlock_recipe("pm-strontium-mixed-oxide-fuel"),
        PM.unlock_recipe("pm-industrial-nuclear-reactor")
    },
    prerequisites = {"pm-hypercooled-liquid-gasses"},
    unit =
    {
      count = 2000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
      },
      time = 360
    }
  },

  --##MARK: Win condition
  {
    type = "technology",
    name = "pm-bohrium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-manganese-54"),
        PM.unlock_recipe("pm-chromium-54"),
        PM.unlock_recipe("pm-bohrium-262")
    },
    prerequisites = {"pm-8-particle-accelerator"},
    research_trigger =
    {
        type = "craft-item",
        item = "pm-seaborgium-263",
        amount = 5
    }
  },
  {
    type = "technology",
    name = "pm-hassium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-neon-isotope-centrifuging"),
        PM.unlock_recipe("pm-hassium-270")
    },
    prerequisites = {"pm-bohrium-processing", "pm-experimental-research-data"},
    unit =
    {
      count = 6000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 1}
      },
      time = 360
    }
  },
  {
    type = "technology",
    name = "pm-meitnerium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-iron-magneto-orbital-trap"),
        PM.unlock_recipe("pm-iron-isotope-centrifuging"),
        PM.unlock_recipe("pm-meitnerium-266")
    },
    prerequisites = {"pm-hassium-processing"},
    unit =
    {
      count = 7000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 1}
      },
      time = 360
    }
  },
  {
    type = "technology",
    name = "pm-12-particle-accelerator",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-advanced-experimental-research-data")
    },
    prerequisites = {"pm-meitnerium-processing"},
    unit =
    {
      count = 8000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 2}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-darmstadium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-nickel-magneto-orbital-trap"),
        PM.unlock_recipe("pm-nickel-isotope-centrifuging"),
        PM.unlock_recipe("pm-darmstadium-269")
    },
    prerequisites = {"pm-meitnerium-processing"},
    unit =
    {
      count = 9000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 2}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-roetgenium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-copper-64"),
        PM.unlock_recipe("pm-copper-64-beta-decay"),
        PM.unlock_recipe("pm-nickel-64"),
        PM.unlock_recipe("pm-roetgenium-272")
    },
    prerequisites = {"pm-darmstadium-processing"},
    unit =
    {
      count = 10000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 2}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-copernicium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-zinc-magneto-orbital-trap"),
        PM.unlock_recipe("pm-zinc-isotope-centrifuging"),
        PM.unlock_recipe("pm-copernicium-277")
    },
    prerequisites = {"pm-roetgenium-processing"},
    unit =
    {
      count = 11000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 2}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-nihonium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-calcium-magneto-orbital-trap"),
        PM.unlock_recipe("pm-calcium-isotope-centrifuging"),
        PM.unlock_recipe("pm-nihonium-288")
    },
    prerequisites = {"pm-copernicium-processing"},
    unit =
    {
      count = 12000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 2}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-flerovium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-flevorium-292"),
        PM.unlock_recipe("pm-flevorium-290")
    },
    prerequisites = {"pm-nihonium-processing"},
    unit =
    {
      count = 13000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 4}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-24-particle-accelerator",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-advanced-advanced-experimental-research-data")
    },
    prerequisites = {"pm-nihonium-processing"},
    unit =
    {
      count = 14000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 4}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-moscovium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-moscovium-288")
    },
    prerequisites = {"pm-flerovium-processing"},
    unit =
    {
      count = 15000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 4}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-livermorium-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-livermorium-296"),
        PM.unlock_recipe("pm-livermorium-293")
    },
    prerequisites = {"pm-moscovium-processing"},
    unit =
    {
      count = 16000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 4}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-tennessine-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-tennessine-297"),
        PM.unlock_recipe("pm-tennessine-294")
    },
    prerequisites = {"pm-livermorium-processing"},
    unit =
    {
      count = 17000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 4}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-oganesson-processing",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-oganesson-294"),
        PM.unlock_recipe("pm-oganesson-294-ampule")
    },
    prerequisites = {"pm-tennessine-processing"},
    unit =
    {
      count = 18000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 8}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-30-particle-accelerator",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        PM.unlock_recipe("pm-advanced-advanced-advanced-experimental-research-data")
    },
    prerequisites = {"pm-tennessine-processing"},
    unit =
    {
      count = 13000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 8}
      },
      time = 720
    }
  },
  {
    type = "technology",
    name = "pm-element-119",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/icons/placeholder-tech.png",
    effects =
    {
        
    },
    prerequisites = {"pm-30-particle-accelerator", "pm-oganesson-processing"},
    unit =
    {
      count = 19000,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 2},
        {"pm-alkali-metal-science-pack", 1},
        {"pm-metalloid-science-pack", 1},
        {"pm-alkaline-earth-metal-science-pack", 1},
        {"pm-advanced-advanced-advanced-transition-metal-science-pack", 1},
        {"pm-noble-gas-science-pack", 1},
        {"pm-lanthanide-science-pack", 1},
        {"pm-actinide-science-pack", 1},
        {"pm-experimental-research-data", 8}
      },
      time = 720
    }
  },


  {
    type = "technology",
    name = "pm-FUCK-transition-metal-science-pack",
    icon_size = 256,
    icon = "__base__/graphics/technology/automation-science-pack.png",
    effects =
    {
      PM.unlock_recipe("pm-FUCK-transition-metal-science-pack")
    },
    prerequisites = {"pm-FUCK"},
    upgrade = true,
    unit =
    {
      count = 200,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-FUCK-advanced-transition-metal-science-pack",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/francium-ATM-science-pack.png",
    effects =
    {
      PM.unlock_recipe("pm-FUCK-advanced-transition-metal-science-pack")
    },
    prerequisites = {"pm-FUCK-transition-metal-science-pack"},
    upgrade = true,
    unit =
    {
      count = 350,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 1},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "pm-FUCK-advanced-advanced-transition-metal-science-pack",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/francium-AATM-science-pack.png",
    effects =
    {
      PM.unlock_recipe("pm-FUCK-advanced-advanced-transition-metal-science-pack")
    },
    prerequisites = {"pm-FUCK-advanced-transition-metal-science-pack"},
    upgrade = true,
    unit =
    {
      count = 450,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-FUCK-post-transition-metal-science-pack",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/francium-PTM-science-pack.png",
    effects =
    {
      PM.unlock_recipe("pm-FUCK-post-transition-metal-science-pack")
    },
    prerequisites = {"pm-FUCK-advanced-advanced-transition-metal-science-pack"},
    upgrade = true,
    unit =
    {
      count = 650,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"pm-post-transition-metal-science-pack", 1},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pm-FUCK-reactive-non-metals-science-pack",
    icon_size = 256,
    icon = "__periodic-madness__/graphics/technology/francium-RNM-science-pack.png",
    effects =
    {
      PM.unlock_recipe("pm-FUCK-reactive-non-metals-science-pack")
    },
    prerequisites = {"pm-FUCK-advanced-advanced-transition-metal-science-pack"},
    upgrade = true,
    unit =
    {
      count = 650,
      ingredients =
      {
        {"automation-science-pack", 2},
        {"logistic-science-pack", 2},
        {"pm-advanced-advanced-transition-metal-science-pack", 2},
        {"chemical-science-pack", 1},
        {"pm-alkali-metal-science-pack", 1},
      },
      time = 60
    }
  },
  -- {
  --    type = "technology",
  --    name = "pm-metharicephentine",
  --    icon_size = 128,
  --    icon = "__periodic-madness__/graphics/technology/metharicephentine.png",
  --    visible_when_disabled = false,
  --    effects =
  --    {
  --        PM.unlock_recipe("pm-metharicephentine")
  --    },
  --    prerequisites = {"advanced-oil-processing"},
  --    unit =
  --    {
  --        count = 250,
  --        ingredients =
  --        {
  --   {"automation-science-pack", 1},
  --   {"logistic-science-pack", 1},
  --   {"pm-advanced-advanced-transition-metal-science-pack", 1}
  --       },
  --       time = 60
  --    }
  --  }
})
