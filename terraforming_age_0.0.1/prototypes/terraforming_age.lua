
local sounds = require("__base__.prototypes.entity.sounds")
local space_age_sounds = require("__space-age__.prototypes.entity.sounds")
local item_sounds = require("__base__.prototypes.item_sounds")
local space_age_item_sounds = require("__space-age__.prototypes.item_sounds")
local item_tints = require("__base__.prototypes.item-tints")
local tile_sounds = require("__base__/prototypes/tile/tile-sounds")





local blank = {
  filename    = "__space_agriculture_pod__/graphics/icons/blank.png",  -- a 1×1 transparent image in your mod
  width       = 1,
  height      = 1,
  frame_count = 1,
  run_mode    = "forward"
}


local function combine_tint(table_1, table_2)
  local t1 = table_1[1]-(1-table_2[1])
  local t2 = table_1[2]-(1-table_2[2])
  local t3 = table_1[3]-(1-table_2[3])
  return {t1,t2,t3}
end

local vulcanus_base_tint = {1,1,1}

local tintable_rock_tint = {0.2588, 0.2588, 0.2588}

local red_pita_tint = {.8,.75,.75}

tintable_rock_tint = combine_tint(vulcanus_base_tint, tintable_rock_tint)
red_pita_tint =  combine_tint(vulcanus_base_tint, red_pita_tint)

local stone_tintable_rock_tint = {0.7529, 0.5804, 0.3137}


local function split_sheet(path, width, height, count, columns, shift, layer)
  local pics = {}
  shift = shift or {0, 0}

  for i = 0, count - 1 do
    local col = (i % columns)
    local row = math.floor(i / columns)
    pics[#pics + 1] = {
      filename = path,
      width    = width,
      height   = height,
      x        = col * width,
      y        = row * height,
      shift    = shift,
	  render_layer = layer
    }
  end

  return pics
end






local plantable_tiles =
{
    "grass-1", "grass-2", "grass-3", "grass-4",
    "dry-dirt", "dirt-1", "dirt-2", "dirt-3", "dirt-4", "dirt-5", "dirt-6", "dirt-7",
    "red-desert-0", "red-desert-1", "red-desert-2", "red-desert-3",
	"volcanic-ash-cracks", "volcanic-ash-dark", "volcanic-ash-flats", "volcanic-ash-light", "volcanic-ash-soil", "volcanic-cracks",
	"volcanic-folds", "volcanic-folds-flat", "volcanic-jagged-ground", "volcanic-pumice-stones", "volcanic-smooth-stone",
	"volcanic-soil-dark", "volcanic-soil-light", 
	"fulgoran-dunes", "fulgoran-dust", "fulgoran-paving", "fulgoran-rock", "fulgoran-machinery", "fulgoran-conduit", "fulgoran-sand",
	"highland-dark-rock", "highland-dark-rock-2", "highland-yellow-rock", "lowland-brown-blubber", "lowland-cream-cauliflower", "lowland-cream-cauliflower-2",
	"lowland-cream-red", "lowland-dead-skin", "lowland-dead-skin-2", "lowland-olive-blubber", "lowland-olive-blubber-2", "lowland-olive-blubber-3",
	"lowland-pale-green", "lowland-red-infection", "lowland-red-vein", "lowland-red-vein-2", "lowland-red-vein-3", "lowland-red-vein-4", "lowland-red-vein-dead",
	"midland-cracked-lichen", "midland-cracked-lichen-dark", "midland-cracked-lichen-dull", "midland-turquoise-bark", "midland-turquoise-bark-2",
	"midland-yellow-crust", "midland-yellow-crust-2", "midland-yellow-crust-3", "midland-yellow-crust-4", "natural-jellynut-soil", "natural-yumako-soil",
	"sand-1", "sand-2", "sand-3", "grass-tile-soft", "grass-tile-fluffy", "grass-tile-patchy", "grass-tile-muddy", "parched-tile", "dry-tile-sandy", "dry-tile-semi-sandy",
	"dry-tile-moist", "dry-tile-coarse", "soil-tile-damp", "soil-tile-dense", "soil-tile-gritty",
	
}



local seconds = 60
local minutes = 60*seconds

local plant_flags = {
  "placeable-neutral",
  "placeable-off-grid",
  "breaths-air"
}



--Noble



data:extend{
    {
    type = "recipe",
    name = "tree-plant-2-recipe",
    icon = "__base__/graphics/icons/tree-02.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aab",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-2", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}


local tree_plant_2 = util.table.deepcopy(data.raw["tree"]["tree-02"])
tree_plant_2.type = "plant"
tree_plant_2.name = "tree-plant-2"
tree_plant_2.localised_name = {
		"plant-name.tree-plant-2"
	  }
tree_plant_2.flags = plant_flags
tree_plant_2.hidden_in_factoriopedia = false
tree_plant_2.factoriopedia_alternative = nil
tree_plant_2.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_2.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_2.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_2.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0}
tree_plant_2.growth_ticks = 10 * minutes
tree_plant_2.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_2.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
  
}


local tree_seed_2 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_2.type = "item"
tree_seed_2.name = "tree-seed-2"
tree_seed_2.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_2.localised_name = {"item-name.tree-seed-2"}
tree_seed_2.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_2.subgroup = "nauvis-agriculture"
tree_seed_2.order = "aab"
tree_seed_2.plant_result = "tree-plant-2"
tree_seed_2.place_result = "tree-plant-2"
tree_seed_2.stack_size = 10
tree_seed_2.weight = 10 * kg
tree_seed_2.fuel_category = "chemical"
tree_seed_2.fuel_value = "100kJ"

data:extend({tree_plant_2, tree_seed_2})




--Polychrome



data:extend{
    {
    type = "recipe",
    name = "tree-plant-3-recipe",
    icon = "__base__/graphics/icons/tree-03.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aac",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-3", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_3 = util.table.deepcopy(data.raw["tree"]["tree-03"])
tree_plant_3.type = "plant"
tree_plant_3.name = "tree-plant-3"
tree_plant_3.localised_name = {
		"plant-name.tree-plant-3"
	  }
tree_plant_3.flags = plant_flags
tree_plant_3.hidden_in_factoriopedia = false
tree_plant_3.factoriopedia_alternative = nil
tree_plant_3.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_3.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_3.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_3.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0}
tree_plant_3.growth_ticks = 10 * minutes
tree_plant_3.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_3.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_3 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_3.type = "item"
tree_seed_3.name = "tree-seed-3"
tree_seed_3.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_3.localised_name = {"item-name.tree-seed-3"}
tree_seed_3.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_3.subgroup = "nauvis-agriculture"
tree_seed_3.order = "aac"
tree_seed_3.plant_result = "tree-plant-3"
tree_seed_3.place_result = "tree-plant-3"
tree_seed_3.stack_size = 10
tree_seed_3.weight = 10 * kg
tree_seed_3.fuel_category = "chemical"
tree_seed_3.fuel_value = "100kJ"

data:extend({tree_plant_3, tree_seed_3})



--Mossheart


data:extend{
    {
    type = "recipe",
    name = "tree-plant-4-recipe",
    icon = "__base__/graphics/icons/tree-05.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aad",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-4", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_4 = util.table.deepcopy(data.raw["tree"]["tree-05"])
tree_plant_4.type = "plant"
tree_plant_4.name = "tree-plant-4"
tree_plant_4.localised_name = {
		"plant-name.tree-plant-4"
	  }
tree_plant_4.flags = plant_flags
tree_plant_4.hidden_in_factoriopedia = false
tree_plant_4.factoriopedia_alternative = nil
tree_plant_4.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_4.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_4.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_4.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0}
tree_plant_4.growth_ticks = 10 * minutes
tree_plant_4.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_4.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_4 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_4.type = "item"
tree_seed_4.name = "tree-seed-4"
tree_seed_4.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_4.localised_name = {"item-name.tree-seed-4"}
tree_seed_4.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_4.subgroup = "nauvis-agriculture"
tree_seed_4.order = "aad"
tree_seed_4.plant_result = "tree-plant-4"
tree_seed_4.place_result = "tree-plant-4"
tree_seed_4.stack_size = 10
tree_seed_4.weight = 10 * kg
tree_seed_4.fuel_category = "chemical"
tree_seed_4.fuel_value = "100kJ"

data:extend({tree_plant_4, tree_seed_4})




--Droopy



data:extend{
    {
    type = "recipe",
    name = "tree-plant-5-recipe",
    icon = "__base__/graphics/icons/tree-06.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aae",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-5", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_5 = util.table.deepcopy(data.raw["tree"]["tree-06"])
tree_plant_5.type = "plant"
tree_plant_5.name = "tree-plant-5"
tree_plant_5.localised_name = {
		"plant-name.tree-plant-5"
	  }
tree_plant_5.flags = plant_flags
tree_plant_5.hidden_in_factoriopedia = false
tree_plant_5.factoriopedia_alternative = nil
tree_plant_5.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_5.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_5.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_5.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3}
tree_plant_5.growth_ticks = 10 * minutes
tree_plant_5.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_5.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_5 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_5.type = "item"
tree_seed_5.name = "tree-seed-5"
tree_seed_5.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_5.localised_name = {"item-name.tree-seed-5"}
tree_seed_5.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_5.subgroup = "nauvis-agriculture"
tree_seed_5.order = "aae"
tree_seed_5.plant_result = "tree-plant-5"
tree_seed_5.place_result = "tree-plant-5"
tree_seed_5.stack_size = 10
tree_seed_5.weight = 10 * kg
tree_seed_5.fuel_category = "chemical"
tree_seed_5.fuel_value = "100kJ"

data:extend({tree_plant_5, tree_seed_5})




--Red Noble




data:extend{
    {
    type = "recipe",
    name = "tree-plant-6-recipe",
    icon = "__base__/graphics/icons/tree-02-red.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aaf",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-6", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_6 = util.table.deepcopy(data.raw["tree"]["tree-02-red"])
tree_plant_6.type = "plant"
tree_plant_6.name = "tree-plant-6"
tree_plant_6.localised_name = {
		"plant-name.tree-plant-6"
	  }
tree_plant_6.flags = plant_flags
tree_plant_6.hidden_in_factoriopedia = false
tree_plant_6.factoriopedia_alternative = nil
tree_plant_6.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_6.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_6.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_6.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0}
tree_plant_6.growth_ticks = 10 * minutes
tree_plant_6.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_6.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_6 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_6.type = "item"
tree_seed_6.name = "tree-seed-6"
tree_seed_6.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_6.localised_name = {"item-name.tree-seed-6"}
tree_seed_6.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_6.subgroup = "nauvis-agriculture"
tree_seed_6.order = "aaf"
tree_seed_6.plant_result = "tree-plant-6"
tree_seed_6.place_result = "tree-plant-6"
tree_seed_6.stack_size = 10
tree_seed_6.weight = 10 * kg
tree_seed_6.fuel_category = "chemical"
tree_seed_6.fuel_value = "100kJ"

data:extend({tree_plant_6, tree_seed_6})





--Aurora




data:extend{
    {
    type = "recipe",
    name = "tree-plant-7-recipe",
    icon = "__base__/graphics/icons/tree-04.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aag",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-7", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_7 = util.table.deepcopy(data.raw["tree"]["tree-04"])
tree_plant_7.type = "plant"
tree_plant_7.name = "tree-plant-7"
tree_plant_7.localised_name = {
		"plant-name.tree-plant-7"
	  }
tree_plant_7.flags = plant_flags
tree_plant_7.hidden_in_factoriopedia = false
tree_plant_7.factoriopedia_alternative = nil
tree_plant_7.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_7.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_7.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_7.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0}
tree_plant_7.growth_ticks = 10 * minutes
tree_plant_7.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_7.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_7 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_7.type = "item"
tree_seed_7.name = "tree-seed-7"
tree_seed_7.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_7.localised_name = {"item-name.tree-seed-7"}
tree_seed_7.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_7.subgroup = "nauvis-agriculture"
tree_seed_7.order = "aag"
tree_seed_7.plant_result = "tree-plant-7"
tree_seed_7.place_result = "tree-plant-7"
tree_seed_7.stack_size = 10
tree_seed_7.weight = 10 * kg
tree_seed_7.fuel_category = "chemical"
tree_seed_7.fuel_value = "100kJ"

data:extend({tree_plant_7, tree_seed_7})





--Conifer



data:extend{
    {
    type = "recipe",
    name = "tree-plant-8-recipe",
    icon = "__base__/graphics/icons/tree-01.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aah",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-8", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_8 = util.table.deepcopy(data.raw["tree"]["tree-01"])
tree_plant_8.type = "plant"
tree_plant_8.name = "tree-plant-8"
tree_plant_8.localised_name = {
		"plant-name.tree-plant-8"
	  }
tree_plant_8.flags = plant_flags
tree_plant_8.hidden_in_factoriopedia = false
tree_plant_8.factoriopedia_alternative = nil
tree_plant_8.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_8.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_8.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_8.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0}
tree_plant_8.growth_ticks = 10 * minutes
tree_plant_8.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_8.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_8 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_8.type = "item"
tree_seed_8.name = "tree-seed-8"
tree_seed_8.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_8.localised_name = {"item-name.tree-seed-8"}
tree_seed_8.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_8.subgroup = "nauvis-agriculture"
tree_seed_8.order = "aah"
tree_seed_8.plant_result = "tree-plant-8"
tree_seed_8.place_result = "tree-plant-8"
tree_seed_8.stack_size = 10
tree_seed_8.weight = 10 * kg
tree_seed_8.fuel_category = "chemical"
tree_seed_8.fuel_value = "100kJ"

data:extend({tree_plant_8, tree_seed_8})



--Olivine



data:extend{
    {
    type = "recipe",
    name = "tree-plant-9-recipe",
    icon = "__base__/graphics/icons/tree-07.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aai",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-9", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_9 = util.table.deepcopy(data.raw["tree"]["tree-07"])
tree_plant_9.type = "plant"
tree_plant_9.name = "tree-plant-9"
tree_plant_9.localised_name = {
		"plant-name.tree-plant-9"
	  }
tree_plant_9.flags = plant_flags
tree_plant_9.hidden_in_factoriopedia = false
tree_plant_9.factoriopedia_alternative = nil
tree_plant_9.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_9.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_9.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_9.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0}
tree_plant_9.growth_ticks = 10 * minutes
tree_plant_9.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_9.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_9 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_9.type = "item"
tree_seed_9.name = "tree-seed-9"
tree_seed_9.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_9.localised_name = {"item-name.tree-seed-9"}
tree_seed_9.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_9.subgroup = "nauvis-agriculture"
tree_seed_9.order = "aai"
tree_seed_9.plant_result = "tree-plant-9"
tree_seed_9.place_result = "tree-plant-9"
tree_seed_9.stack_size = 10
tree_seed_9.weight = 10 * kg
tree_seed_9.fuel_category = "chemical"
tree_seed_9.fuel_value = "100kJ"

data:extend({tree_plant_9, tree_seed_9})




--Stoic Red 



data:extend{
    {
    type = "recipe",
    name = "tree-plant-10-recipe",
    icon = "__base__/graphics/icons/tree-09-red.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aaj",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-10", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_10 = util.table.deepcopy(data.raw["tree"]["tree-09-red"])
tree_plant_10.type = "plant"
tree_plant_10.name = "tree-plant-10"
tree_plant_10.localised_name = {
		"plant-name.tree-plant-10"
	  }
tree_plant_10.flags = plant_flags
tree_plant_10.hidden_in_factoriopedia = false
tree_plant_10.factoriopedia_alternative = nil
tree_plant_10.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_10.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_10.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_10.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1}
tree_plant_10.growth_ticks = 10 * minutes
tree_plant_10.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_10.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_10 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_10.type = "item"
tree_seed_10.name = "tree-seed-10"
tree_seed_10.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_10.localised_name = {"item-name.tree-seed-10"}
tree_seed_10.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_10.subgroup = "nauvis-agriculture"
tree_seed_10.order = "aaj"
tree_seed_10.plant_result = "tree-plant-10"
tree_seed_10.place_result = "tree-plant-10"
tree_seed_10.stack_size = 10
tree_seed_10.weight = 10 * kg
tree_seed_10.fuel_category = "chemical"
tree_seed_10.fuel_value = "100kJ"

data:extend({tree_plant_10, tree_seed_10})





--Stoic Green



data:extend{
    {
    type = "recipe",
    name = "tree-plant-11-recipe",
    icon = "__base__/graphics/icons/tree-09.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aak",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-11", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_11 = util.table.deepcopy(data.raw["tree"]["tree-09"])
tree_plant_11.type = "plant"
tree_plant_11.name = "tree-plant-11"
tree_plant_11.localised_name = {
		"plant-name.tree-plant-11"
	  }
tree_plant_11.flags = plant_flags
tree_plant_11.hidden_in_factoriopedia = false
tree_plant_11.factoriopedia_alternative = nil
tree_plant_11.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_11.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_11.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_11.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1}
tree_plant_11.growth_ticks = 10 * minutes
tree_plant_11.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_11.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_11 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_11.type = "item"
tree_seed_11.name = "tree-seed-11"
tree_seed_11.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_11.localised_name = {"item-name.tree-seed-11"}
tree_seed_11.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_11.subgroup = "nauvis-agriculture"
tree_seed_11.order = "aak"
tree_seed_11.plant_result = "tree-plant-11"
tree_seed_11.place_result = "tree-plant-11"
tree_seed_11.stack_size = 10
tree_seed_11.weight = 10 * kg
tree_seed_11.fuel_category = "chemical"
tree_seed_11.fuel_value = "100kJ"

data:extend({tree_plant_11, tree_seed_11})





--Stoic Brown



data:extend{
    {
    type = "recipe",
    name = "tree-plant-14-recipe",
    icon = "__base__/graphics/icons/tree-09-brown.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aal",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-14", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_14 = util.table.deepcopy(data.raw["tree"]["tree-09-brown"])
tree_plant_14.type = "plant"
tree_plant_14.name = "tree-plant-14"
tree_plant_14.localised_name = {
		"plant-name.tree-plant-14"
	  }
tree_plant_14.flags = plant_flags
tree_plant_14.hidden_in_factoriopedia = false
tree_plant_14.factoriopedia_alternative = nil
tree_plant_14.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_14.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_14.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_14.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1}
tree_plant_14.growth_ticks = 10 * minutes
tree_plant_14.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_14.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_14 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_14.type = "item"
tree_seed_14.name = "tree-seed-14"
tree_seed_14.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_14.localised_name = {"item-name.tree-seed-14"}
tree_seed_14.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_14.subgroup = "nauvis-agriculture"
tree_seed_14.order = "aal"
tree_seed_14.plant_result = "tree-plant-14"
tree_seed_14.place_result = "tree-plant-14"
tree_seed_14.stack_size = 10
tree_seed_14.weight = 10 * kg
tree_seed_14.fuel_category = "chemical"
tree_seed_14.fuel_value = "100kJ"

data:extend({tree_plant_14, tree_seed_14})




--Hazel



data:extend{
    {
    type = "recipe",
    name = "tree-plant-12-recipe",
    icon = "__base__/graphics/icons/tree-08-brown.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aam",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-12", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_12 = util.table.deepcopy(data.raw["tree"]["tree-08-brown"])
tree_plant_12.type = "plant"
tree_plant_12.name = "tree-plant-12"
tree_plant_12.localised_name = {
		"plant-name.tree-plant-12"
	  }
tree_plant_12.flags = plant_flags
tree_plant_12.hidden_in_factoriopedia = false
tree_plant_12.factoriopedia_alternative = nil
tree_plant_12.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_12.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_12.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_12.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0}
tree_plant_12.growth_ticks = 10 * minutes
tree_plant_12.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_12.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_12 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_12.type = "item"
tree_seed_12.name = "tree-seed-12"
tree_seed_12.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_12.localised_name = {"item-name.tree-seed-12"}
tree_seed_12.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_12.subgroup = "nauvis-agriculture"
tree_seed_12.order = "aam"
tree_seed_12.plant_result = "tree-plant-12"
tree_seed_12.place_result = "tree-plant-12"
tree_seed_12.stack_size = 10
tree_seed_12.weight = 10 * kg
tree_seed_12.fuel_category = "chemical"
tree_seed_12.fuel_value = "100kJ"

data:extend({tree_plant_12, tree_seed_12})




-- Russet



data:extend{
    {
    type = "recipe",
    name = "tree-plant-13-recipe",
    icon = "__base__/graphics/icons/tree-08-red.png",
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aan",
    enabled = false,
    allow_productivity = true,
    energy_required = 2,
    ingredients = {{type = "item", name = "wood", amount = 2}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "tree-seed-13", amount = 1},
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

local tree_plant_13 = util.table.deepcopy(data.raw["tree"]["tree-08-red"])
tree_plant_13.type = "plant"
tree_plant_13.name = "tree-plant-13"
tree_plant_13.localised_name = {
		"plant-name.tree-plant-13"
	  }
tree_plant_13.flags = plant_flags
tree_plant_13.hidden_in_factoriopedia = false
tree_plant_13.factoriopedia_alternative = nil
tree_plant_13.map_color = {0.19, 0.39, 0.19, 0.40}
tree_plant_13.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
tree_plant_13.minable =
{
  mining_particle = "wooden-particle",
  mining_time = 0.5,
  results = {{type = "item", name = "wood", amount = 4}},
}
tree_plant_13.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0}
tree_plant_13.growth_ticks = 10 * minutes
tree_plant_13.surface_conditions = { {property = "pressure", min = 800, max = 4000}}
tree_plant_13.autoplace =
{
  probability_expression = 0,
  tile_restriction = plantable_tiles,
}

local tree_seed_13 = util.table.deepcopy(data.raw["item"]["tree-seed"])
tree_seed_13.type = "item"
tree_seed_13.name = "tree-seed-13"
tree_seed_13.icon = "__space-age__/graphics/icons/tree-seed.png"
tree_seed_13.localised_name = {"item-name.tree-seed-13"}
tree_seed_13.pictures = {
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-1.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-2.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-3.png", scale = 0.5, mipmap_count = 4 },
  { size = 64, filename = "__space-age__/graphics/icons/tree-seed-4.png", scale = 0.5, mipmap_count = 4 }}
tree_seed_13.subgroup = "nauvis-agriculture"
tree_seed_13.order = "aan"
tree_seed_13.plant_result = "tree-plant-13"
tree_seed_13.place_result = "tree-plant-13"
tree_seed_13.stack_size = 10
tree_seed_13.weight = 10 * kg
tree_seed_13.fuel_category = "chemical"
tree_seed_13.fuel_value = "100kJ"

data:extend({tree_plant_13, tree_seed_13})










data:extend{
	{
	name = "green-bush-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/green-bush-mini-icon-sized.png",
	icon_size = 57,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.green-mini-bush-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "green-mini-bush", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
	  pictures = {
	  --gBushMini :)
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-00.png",
		width = 62,
		height = 45,
		shift = util.by_pixel(3.5, 1.25),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-01.png",
		width = 73,
		height = 46,
		shift = util.by_pixel(4.25, -1),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-02.png",
		width = 58,
		height = 38,
		shift = util.by_pixel(3, -1.5),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-03.png",
		width = 61,
		height = 51,
		shift = util.by_pixel(0.25, 1.25),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-04.png",
		width = 55,
		height = 44,
		shift = util.by_pixel(2.75, -3),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-05.png",
		width = 57,
		height = 42,
		shift = util.by_pixel(-0.75, -1.5),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-06.png",
		width = 64,
		height = 43,
		shift = util.by_pixel(4.5, -1.75),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-07.png",
		width = 64,
		height = 49,
		shift = util.by_pixel(1.5, -3.75),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-08.png",
		width = 53,
		height = 36,
		shift = util.by_pixel(-0.75, -0.5),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-09.png",
		width = 47,
		height = 33,
		shift = util.by_pixel(3.75, -2.25),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-10.png",
		width = 39,
		height = 31,
		shift = util.by_pixel(0.25, -2.75),
		scale = 0.5
	  },
	  {
		filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-11.png",
		width = 41,
		height = 25,
		shift = util.by_pixel(0.75, -0.25),
		scale = 0.5
	  }
	  }
	}
}


local green_mini_bush = util.table.deepcopy(data.raw["item"]["stone-wall"])
green_mini_bush.type = "item"
green_mini_bush.name = "green-mini-bush"
green_mini_bush.icon = "__terraforming_age__/graphics/icons/green-bush-mini-icon-sized.png"
green_mini_bush.icon_size = 57
green_mini_bush.localised_name = {"item-name.green-mini-bush"}
green_mini_bush.pictures = {
  {
	filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-00.png",
	width = 62,
	height = 45,
	shift = util.by_pixel(3.5, 1.25),
	scale = 0.5
  },
  {
	filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-01.png",
	width = 73,
	height = 46,
	shift = util.by_pixel(4.25, -1),
	scale = 0.5
  },
  {
	filename = "__base__/graphics/decorative/green-bush-mini/green-bush-mini-02.png",
	width = 58,
	height = 38,
	shift = util.by_pixel(3, -1.5),
	scale = 0.5
  }
}
green_mini_bush.subgroup = "nauvis-agriculture"
green_mini_bush.order = "ao"
green_mini_bush.place_result = "green-bush-placable"
green_mini_bush.stack_size = 200
green_mini_bush.weight = 10 * kg
green_mini_bush.fuel_category = "chemical"
green_mini_bush.fuel_value = "100kJ"

data:extend({green_mini_bush})

data:extend{
    {
    type = "recipe",
    name = "green-mini-bush-recipe",
    icon = "__terraforming_age__/graphics/icons/green-bush-mini-icon-sized.png",
	icon_size = 57,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "ao",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "green-mini-bush", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}


--Green asterisk


data:extend{
	{
	name = "green-asterisk-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/green-asterisk-icon-sized.png",
	icon_size = 80,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.green-asterisk-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "green-asterisk", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
	  pictures =
    {
      --gAst
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-00.png",
        priority = base_decorative_sprite_priority,
        width = 120,
        height = 80,
        shift = util.by_pixel(5, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-01.png",
        priority = base_decorative_sprite_priority,
        width = 130,
        height = 95,
        shift = util.by_pixel(1, -5.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-02.png",
        priority = base_decorative_sprite_priority,
        width = 122,
        height = 76,
        shift = util.by_pixel(0, 1),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-03.png",
        priority = base_decorative_sprite_priority,
        width = 121,
        height = 75,
        shift = util.by_pixel(5.75, -0.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-04.png",
        priority = base_decorative_sprite_priority,
        width = 85,
        height = 77,
        shift = util.by_pixel(3.75, -3.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-05.png",
        priority = base_decorative_sprite_priority,
        width = 132,
        height = 77,
        shift = util.by_pixel(-0.5, -1.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-06.png",
        priority = base_decorative_sprite_priority,
        width = 84,
        height = 92,
        shift = util.by_pixel(3, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-07.png",
        priority = base_decorative_sprite_priority,
        width = 118,
        height = 79,
        shift = util.by_pixel(6, -2.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-08.png",
        priority = base_decorative_sprite_priority,
        width = 104,
        height = 78,
        shift = util.by_pixel(3.5, 0.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-09.png",
        priority = base_decorative_sprite_priority,
        width = 88,
        height = 61,
        shift = util.by_pixel(-1, -2.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-10.png",
        priority = base_decorative_sprite_priority,
        width = 89,
        height = 63,
        shift = util.by_pixel(2.75, -9.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-11.png",
        priority = base_decorative_sprite_priority,
        width = 91,
        height = 58,
        shift = util.by_pixel(13.75, -1),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-12.png",
        priority = base_decorative_sprite_priority,
        width = 90,
        height = 64,
        shift = util.by_pixel(-7.5, 2),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-13.png",
        priority = base_decorative_sprite_priority,
        width = 89,
        height = 73,
        shift = util.by_pixel(4.25, -4.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-14.png",
        priority = base_decorative_sprite_priority,
        width = 78,
        height = 56,
        shift = util.by_pixel(1, -3),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-15.png",
        priority = base_decorative_sprite_priority,
        width = 85,
        height = 51,
        shift = util.by_pixel(3.25, -0.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-16.png",
        priority = base_decorative_sprite_priority,
        width = 92,
        height = 71,
        shift = util.by_pixel(8, -1.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-17.png",
        priority = base_decorative_sprite_priority,
        width = 90,
        height = 65,
        shift = util.by_pixel(3, -0.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-18.png",
        priority = base_decorative_sprite_priority,
        width = 117,
        height = 69,
        shift = util.by_pixel(4.25, -4.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-19.png",
        priority = base_decorative_sprite_priority,
        width = 82,
        height = 64,
        shift = util.by_pixel(0.5, -2),
        scale = 0.5
      }
    }
}
}


local green_asterisk = util.table.deepcopy(data.raw["item"]["stone-wall"])
green_asterisk.type = "item"
green_asterisk.name = "green-asterisk"
green_asterisk.icon = "__terraforming_age__/graphics/icons/green-asterisk-icon-sized.png"
green_asterisk.icon_size = 80
green_asterisk.localised_name = {"item-name.green-asterisk"}
green_asterisk.pictures = {
   {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-19.png",
        priority = base_decorative_sprite_priority,
        width = 82,
        height = 64,
        shift = util.by_pixel(0.5, -2),
        scale = 0.5
  },
  {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-10.png",
        priority = base_decorative_sprite_priority,
        width = 89,
        height = 63,
        shift = util.by_pixel(2.75, -9.75),
        scale = 0.5
  },
  {
        filename = "__base__/graphics/decorative/green-asterisk/green-asterisk-00.png",
        priority = base_decorative_sprite_priority,
        width = 120,
        height = 80,
        shift = util.by_pixel(5, -4),
        scale = 0.5
  }
}
green_asterisk.subgroup = "nauvis-agriculture"
green_asterisk.order = "aw"
green_asterisk.place_result = "green-asterisk-placable"
green_asterisk.stack_size = 200
green_asterisk.weight = 10 * kg
green_asterisk.fuel_category = "chemical"
green_asterisk.fuel_value = "100kJ"

data:extend({green_asterisk})

data:extend{
    {
    type = "recipe",
    name = "green-asterisk-recipe",
    icon = "__terraforming_age__/graphics/icons/green-asterisk-icon-sized.png",
	icon_size = 80,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aw",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "green-asterisk", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}




--Pink Gravewart


data:extend{
	{
	name = "pink-gravewort-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/fulgoran-gravewort-icon-sized.png",
	icon_size = 80,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.3, -0.3}, {0.3, 0.3}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.pink-gravewort-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "pink-gravewort", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
	  pictures = {
      {
        filename = "__terraforming_age__/graphics/fulgoran/fulgoran-gravewort-single-1.png",
        priority = base_decorative_sprite_priority,
        width = 192,
        height = 128,
        shift = util.by_pixel(0, 4),
        scale = 0.5
      },
	  {
        filename = "__terraforming_age__/graphics/fulgoran/fulgoran-gravewort-single-2.png",
        priority = base_decorative_sprite_priority,
        width = 192,
        height = 128,
        shift = util.by_pixel(0, 4),
        scale = 0.5
      },
	  {
        filename = "__terraforming_age__/graphics/fulgoran/fulgoran-gravewort-single-3.png",
        priority = base_decorative_sprite_priority,
        width = 192,
        height = 128,
        shift = util.by_pixel(0, 4),
        scale = 0.5
      },
	  {
        filename = "__terraforming_age__/graphics/fulgoran/fulgoran-gravewort-single-4.png",
        priority = base_decorative_sprite_priority,
        width = 192,
        height = 128,
        shift = util.by_pixel(0, 4),
        scale = 0.5
      },
	  {
        filename = "__terraforming_age__/graphics/fulgoran/fulgoran-gravewort-single-5.png",
        priority = base_decorative_sprite_priority,
        width = 192,
        height = 128,
        shift = util.by_pixel(0, 4),
        scale = 0.5
      }
    }
  }
}


local pink_gravewort = util.table.deepcopy(data.raw["item"]["stone-wall"])
pink_gravewort.type = "item"
pink_gravewort.name = "pink-gravewort"
pink_gravewort.icon = "__terraforming_age__/graphics/icons/fulgoran-gravewort-icon-sized.png"
pink_gravewort.icon_size = 100
pink_gravewort.localised_name = {"item-name.pink-gravewort"}
pink_gravewort.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/fulgoran-gravewort-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 100,
        height = 100,
        shift = util.by_pixel(0.5, -2),
        scale = 0.5
  }
}
pink_gravewort.subgroup = "nauvis-agriculture"
pink_gravewort.order = "an"
pink_gravewort.place_result = "pink-gravewort-placable"
pink_gravewort.stack_size = 200
pink_gravewort.weight = 10 * kg
pink_gravewort.fuel_category = "chemical"
pink_gravewort.fuel_value = "100kJ"

data:extend({pink_gravewort})

data:extend{
    {
    type = "recipe",
    name = "pink-gravewort-recipe",
    icon = "__terraforming_age__/graphics/icons/fulgoran-gravewort-icon-sized.png",
	icon_size = 100,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "an",
    enabled = false,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    {
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "pink-gravewort", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}



--Green Croton


data:extend{
	{
	name = "green-croton-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/green-croton-icon-sized.png",
	icon_size = 50,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.green-croton-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "green-croton", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {
      --crotonG
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-00.png",
        priority = base_decorative_sprite_priority,
        width = 77,
        height = 54,
        shift = util.by_pixel(4.25, -3),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-01.png",
        priority = base_decorative_sprite_priority,
        width = 78,
        height = 52,
        shift = util.by_pixel(6, -3.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-02.png",
        priority = base_decorative_sprite_priority,
        width = 71,
        height = 54,
        shift = util.by_pixel(6.75, -4.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-03.png",
        priority = base_decorative_sprite_priority,
        width = 70,
        height = 56,
        shift = util.by_pixel(4, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-04.png",
        priority = base_decorative_sprite_priority,
        width = 74,
        height = 54,
        shift = util.by_pixel(5.5, -5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-05.png",
        priority = base_decorative_sprite_priority,
        width = 71,
        height = 53,
        shift = util.by_pixel(7.75, -4.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-06.png",
        priority = base_decorative_sprite_priority,
        width = 71,
        height = 49,
        shift = util.by_pixel(4.25, -3.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-07.png",
        priority = base_decorative_sprite_priority,
        width = 65,
        height = 42,
        shift = util.by_pixel(4.75, -2.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-08.png",
        priority = base_decorative_sprite_priority,
        width = 70,
        height = 56,
        shift = util.by_pixel(6, -3.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-09.png",
        priority = base_decorative_sprite_priority,
        width = 65,
        height = 48,
        shift = util.by_pixel(4.25, -3.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-10.png",
        priority = base_decorative_sprite_priority,
        width = 53,
        height = 42,
        shift = util.by_pixel(4.25, -3.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-11.png",
        priority = base_decorative_sprite_priority,
        width = 49,
        height = 33,
        shift = util.by_pixel(3.75, -2.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-12.png",
        priority = base_decorative_sprite_priority,
        width = 59,
        height = 48,
        shift = util.by_pixel(6.75, -4.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-13.png",
        priority = base_decorative_sprite_priority,
        width = 49,
        height = 35,
        shift = util.by_pixel(4.75, -3.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-14.png",
        priority = base_decorative_sprite_priority,
        width = 59,
        height = 41,
        shift = util.by_pixel(3.75, -4.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-15.png",
        priority = base_decorative_sprite_priority,
        width = 50,
        height = 35,
        shift = util.by_pixel(4.5, -2.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-16.png",
        priority = base_decorative_sprite_priority,
        width = 64,
        height = 42,
        shift = util.by_pixel(5, -2.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-17.png",
        priority = base_decorative_sprite_priority,
        width = 43,
        height = 31,
        shift = util.by_pixel(3.75, -2.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-18.png",
        priority = base_decorative_sprite_priority,
        width = 43,
        height = 32,
        shift = util.by_pixel(5.25, -3.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-19.png",
        priority = base_decorative_sprite_priority,
        width = 36,
        height = 30,
        shift = util.by_pixel(3, -2),
        scale = 0.5
      }
    }
}
}


local green_croton = util.table.deepcopy(data.raw["item"]["stone-wall"])
green_croton.type = "item"
green_croton.name = "green-croton"
green_croton.icon = "__terraforming_age__/graphics/icons/green-croton-icon-sized.png"
green_croton.icon_size = 50
green_croton.localised_name = {"item-name.green-croton"}
green_croton.pictures = {
   {
        filename = "__base__/graphics/decorative/green-croton/green-croton-00.png",
        priority = base_decorative_sprite_priority,
        width = 77,
        height = 54,
        shift = util.by_pixel(4.25, -3),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-01.png",
        priority = base_decorative_sprite_priority,
        width = 78,
        height = 52,
        shift = util.by_pixel(6, -3.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-croton/green-croton-02.png",
        priority = base_decorative_sprite_priority,
        width = 71,
        height = 54,
        shift = util.by_pixel(6.75, -4.5),
        scale = 0.5
      },
}
green_croton.subgroup = "nauvis-agriculture"
green_croton.order = "aj"
green_croton.place_result = "green-croton-placable"
green_croton.stack_size = 200
green_croton.weight = 10 * kg
green_croton.fuel_category = "chemical"
green_croton.fuel_value = "100kJ"

data:extend({green_croton})

data:extend{
    {
    type = "recipe",
    name = "green-croton-recipe",
    icon = "__terraforming_age__/graphics/icons/green-croton-icon-sized.png",
	icon_size = 50,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aj",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "green-croton", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}



--Red Croton




data:extend{
	{
	name = "red-croton-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/red-croton-icon-sized.png",
	icon_size = 50,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.red-croton-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "red-croton", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {
      --crotonR
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-00.png",
        priority = base_decorative_sprite_priority,
        width = 76,
        height = 55,
        shift = util.by_pixel(7, -5.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-01.png",
        priority = base_decorative_sprite_priority,
        width = 76,
        height = 57,
        shift = util.by_pixel(7, -5.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-02.png",
        priority = base_decorative_sprite_priority,
        width = 81,
        height = 55,
        shift = util.by_pixel(7.75, -5.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-03.png",
        priority = base_decorative_sprite_priority,
        width = 75,
        height = 59,
        shift = util.by_pixel(7.75, -6.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-04.png",
        priority = base_decorative_sprite_priority,
        width = 69,
        height = 56,
        shift = util.by_pixel(5.75, -5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-05.png",
        priority = base_decorative_sprite_priority,
        width = 66,
        height = 49,
        shift = util.by_pixel(6, -4.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-06.png",
        priority = base_decorative_sprite_priority,
        width = 80,
        height = 54,
        shift = util.by_pixel(7, -5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-07.png",
        priority = base_decorative_sprite_priority,
        width = 55,
        height = 48,
        shift = util.by_pixel(6.25, -5.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-08.png",
        priority = base_decorative_sprite_priority,
        width = 82,
        height = 57,
        shift = util.by_pixel(10, -6.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-09.png",
        priority = base_decorative_sprite_priority,
        width = 77,
        height = 55,
        shift = util.by_pixel(8.25, -6.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-10.png",
        priority = base_decorative_sprite_priority,
        width = 77,
        height = 52,
        shift = util.by_pixel(8.75, -6.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-11.png",
        priority = base_decorative_sprite_priority,
        width = 60,
        height = 41,
        shift = util.by_pixel(7.5, -4.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-12.png",
        priority = base_decorative_sprite_priority,
        width = 63,
        height = 53,
        shift = util.by_pixel(6.75, -5.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-13.png",
        priority = base_decorative_sprite_priority,
        width = 57,
        height = 37,
        shift = util.by_pixel(6.25, -4.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-14.png",
        priority = base_decorative_sprite_priority,
        width = 70,
        height = 50,
        shift = util.by_pixel(6.5, -5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-15.png",
        priority = base_decorative_sprite_priority,
        width = 56,
        height = 38,
        shift = util.by_pixel(5.5, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-16.png",
        priority = base_decorative_sprite_priority,
        width = 80,
        height = 48,
        shift = util.by_pixel(9, -4.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-17.png",
        priority = base_decorative_sprite_priority,
        width = 55,
        height = 43,
        shift = util.by_pixel(5.75, -4.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-18.png",
        priority = base_decorative_sprite_priority,
        width = 56,
        height = 38,
        shift = util.by_pixel(6, -3.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-19.png",
        priority = base_decorative_sprite_priority,
        width = 43,
        height = 33,
        shift = util.by_pixel(4.25, -3.75),
        scale = 0.5
      }
    }
}
}


local red_croton = util.table.deepcopy(data.raw["item"]["stone-wall"])
red_croton.type = "item"
red_croton.name = "red-croton"
red_croton.icon = "__terraforming_age__/graphics/icons/red-croton-icon-sized.png"
red_croton.icon_size = 50
red_croton.localised_name = {"item-name.red-croton"}
red_croton.pictures = {
   {
        filename = "__base__/graphics/decorative/red-croton/red-croton-00.png",
        priority = base_decorative_sprite_priority,
        width = 76,
        height = 55,
        shift = util.by_pixel(7, -5.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-01.png",
        priority = base_decorative_sprite_priority,
        width = 76,
        height = 57,
        shift = util.by_pixel(7, -5.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-croton/red-croton-02.png",
        priority = base_decorative_sprite_priority,
        width = 81,
        height = 55,
        shift = util.by_pixel(7.75, -5.25),
        scale = 0.5
      },
}
red_croton.subgroup = "nauvis-agriculture"
red_croton.order = "aj"
red_croton.place_result = "red-croton-placable"
red_croton.stack_size = 200
red_croton.weight = 10 * kg
red_croton.fuel_category = "chemical"
red_croton.fuel_value = "100kJ"

data:extend({red_croton})

data:extend{
    {
    type = "recipe",
    name = "red-croton-recipe",
    icon = "__terraforming_age__/graphics/icons/red-croton-icon-sized.png",
	icon_size = 50,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aj",
    enabled = false,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "red-croton", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}








--Green pita


data:extend{
	{
	name = "green-pita-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/green-pita-icon-sized.png",
	icon_size = 110,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.green-pita-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "green-pita", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {
      --gpita
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-00.png",
        priority = base_decorative_sprite_priority,
        width = 153,
        height = 104,
        shift = util.by_pixel(11.25, -5.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-01.png",
        priority = base_decorative_sprite_priority,
        width = 146,
        height = 104,
        shift = util.by_pixel(11.5, -9.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-02.png",
        priority = base_decorative_sprite_priority,
        width = 120,
        height = 83,
        shift = util.by_pixel(9.5, -6.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-03.png",
        priority = base_decorative_sprite_priority,
        width = 121,
        height = 84,
        shift = util.by_pixel(10.25, -6),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-04.png",
        priority = base_decorative_sprite_priority,
        width = 144,
        height = 95,
        shift = util.by_pixel(12.5, -9.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-05.png",
        priority = base_decorative_sprite_priority,
        width = 140,
        height = 92,
        shift = util.by_pixel(8.5, -7.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-06.png",
        priority = base_decorative_sprite_priority,
        width = 156,
        height = 120,
        shift = util.by_pixel(7, -7),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-07.png",
        priority = base_decorative_sprite_priority,
        width = 155,
        height = 123,
        shift = util.by_pixel(10.25, -5.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-08.png",
        priority = base_decorative_sprite_priority,
        width = 162,
        height = 116,
        shift = util.by_pixel(11.5, -6.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-09.png",
        priority = base_decorative_sprite_priority,
        width = 123,
        height = 78,
        shift = util.by_pixel(6.25, -4.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-10.png",
        priority = base_decorative_sprite_priority,
        width = 99,
        height = 70,
        shift = util.by_pixel(4.25, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-11.png",
        priority = base_decorative_sprite_priority,
        width = 98,
        height = 64,
        shift = util.by_pixel(6.5, -2.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-12.png",
        priority = base_decorative_sprite_priority,
        width = 99,
        height = 77,
        shift = util.by_pixel(6.25, -5.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-13.png",
        priority = base_decorative_sprite_priority,
        width = 109,
        height = 71,
        shift = util.by_pixel(8.25, -4.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-14.png",
        priority = base_decorative_sprite_priority,
        width = 100,
        height = 68,
        shift = util.by_pixel(6.5, -5),
        scale = 0.5
      }
    }
}
}


local green_pita = util.table.deepcopy(data.raw["item"]["stone-wall"])
green_pita.type = "item"
green_pita.name = "green-pita"
green_pita.icon = "__terraforming_age__/graphics/icons/green-pita-icon-sized.png"
green_pita.icon_size = 110
green_pita.localised_name = {"item-name.green-pita"}
green_pita.pictures = {
   {
        filename = "__base__/graphics/decorative/green-pita/green-pita-00.png",
        priority = base_decorative_sprite_priority,
        width = 153,
        height = 104,
        shift = util.by_pixel(11.25, -5.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-01.png",
        priority = base_decorative_sprite_priority,
        width = 146,
        height = 104,
        shift = util.by_pixel(11.5, -9.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-pita/green-pita-02.png",
        priority = base_decorative_sprite_priority,
        width = 120,
        height = 83,
        shift = util.by_pixel(9.5, -6.25),
        scale = 0.5
      },
}
green_pita.subgroup = "nauvis-agriculture"
green_pita.order = "as"
green_pita.place_result = "green-pita-placable"
green_pita.stack_size = 200
green_pita.weight = 10 * kg
green_pita.fuel_category = "chemical"
green_pita.fuel_value = "100kJ"

data:extend({green_pita})

data:extend{
    {
    type = "recipe",
    name = "green-pita-recipe",
    icon = "__terraforming_age__/graphics/icons/green-pita-icon-sized.png",
	icon_size = 110,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "as",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "green-pita", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

--Red pita




data:extend{
	{
	name = "red-pita-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/red-pita-icon-sized.png",
	icon_size = 120,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.red-pita-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "red-pita", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {
      --rpita
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-00.png",
        priority = base_decorative_sprite_priority,
        width = 152,
        height = 98,
        shift = util.by_pixel(10.5, -7.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-01.png",
        priority = base_decorative_sprite_priority,
        width = 146,
        height = 109,
        shift = util.by_pixel(13, -6.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-02.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 82,
        shift = util.by_pixel(10.75, -7.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-03.png",
        priority = base_decorative_sprite_priority,
        width = 118,
        height = 84,
        shift = util.by_pixel(9.5, -5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-04.png",
        priority = base_decorative_sprite_priority,
        width = 149,
        height = 99,
        shift = util.by_pixel(13.75, -7.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-05.png",
        priority = base_decorative_sprite_priority,
        width = 142,
        height = 93,
        shift = util.by_pixel(13, -8.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-06.png",
        priority = base_decorative_sprite_priority,
        width = 177,
        height = 106,
        shift = util.by_pixel(8.25, -5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-07.png",
        priority = base_decorative_sprite_priority,
        width = 167,
        height = 120,
        shift = util.by_pixel(10.25, -6.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-08.png",
        priority = base_decorative_sprite_priority,
        width = 168,
        height = 128,
        shift = util.by_pixel(10.5, -6),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-09.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 85,
        shift = util.by_pixel(4.25, -7.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-10.png",
        priority = base_decorative_sprite_priority,
        width = 109,
        height = 69,
        shift = util.by_pixel(7.25, -3.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-11.png",
        priority = base_decorative_sprite_priority,
        width = 93,
        height = 70,
        shift = util.by_pixel(5.75, -4.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-12.png",
        priority = base_decorative_sprite_priority,
        width = 107,
        height = 74,
        shift = util.by_pixel(7.75, -5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-13.png",
        priority = base_decorative_sprite_priority,
        width = 114,
        height = 70,
        shift = util.by_pixel(12, -4.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-14.png",
        priority = base_decorative_sprite_priority,
        width = 89,
        height = 71,
        shift = util.by_pixel(3.75, -7.25),
        scale = 0.5
      }
    }
}
}


local red_pita = util.table.deepcopy(data.raw["item"]["stone-wall"])
red_pita.type = "item"
red_pita.name = "red-pita"
red_pita.icon = "__terraforming_age__/graphics/icons/red-pita-icon-sized.png"
red_pita.icon_size = 120
red_pita.localised_name = {"item-name.red-pita"}
red_pita.pictures = {
   {
        filename = "__base__/graphics/decorative/red-pita/red-pita-00.png",
        priority = base_decorative_sprite_priority,
        width = 152,
        height = 98,
        shift = util.by_pixel(10.5, -7.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-01.png",
        priority = base_decorative_sprite_priority,
        width = 146,
        height = 109,
        shift = util.by_pixel(13, -6.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-02.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 82,
        shift = util.by_pixel(10.75, -7.5),
        scale = 0.5
      },
}
red_pita.subgroup = "nauvis-agriculture"
red_pita.order = "as"
red_pita.place_result = "red-pita-placable"
red_pita.stack_size = 200
red_pita.weight = 10 * kg
red_pita.fuel_category = "chemical"
red_pita.fuel_value = "100kJ"

data:extend({red_pita})

data:extend{
    {
    type = "recipe",
    name = "red-pita-recipe",
    icon = "__terraforming_age__/graphics/icons/red-pita-icon-sized.png",
	icon_size = 120,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "as",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "red-pita", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}





--Fuchsia pita


data:extend{
	{
	name = "fuchsia-pita-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/fuchsia-pita-icon-sized.png",
	icon_size = 110,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.fuchsia-pita-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "fuchsia-pita", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {

      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-00.png",
        priority = base_decorative_sprite_priority,
        width = 152,
        height = 98,
        shift = util.by_pixel(10.5, -7.5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-01.png",
        priority = base_decorative_sprite_priority,
        width = 146,
        height = 109,
        shift = util.by_pixel(13, -6.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-02.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 82,
        shift = util.by_pixel(10.75, -7.5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-03.png",
        priority = base_decorative_sprite_priority,
        width = 118,
        height = 84,
        shift = util.by_pixel(9.5, -5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-04.png",
        priority = base_decorative_sprite_priority,
        width = 149,
        height = 99,
        shift = util.by_pixel(13.75, -7.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-05.png",
        priority = base_decorative_sprite_priority,
        width = 142,
        height = 93,
        shift = util.by_pixel(13, -8.25),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-06.png",
        priority = base_decorative_sprite_priority,
        width = 177,
        height = 106,
        shift = util.by_pixel(8.25, -5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-07.png",
        priority = base_decorative_sprite_priority,
        width = 167,
        height = 120,
        shift = util.by_pixel(10.25, -6.5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-08.png",
        priority = base_decorative_sprite_priority,
        width = 168,
        height = 128,
        shift = util.by_pixel(10.5, -6),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-09.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 85,
        shift = util.by_pixel(4.25, -7.25),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-10.png",
        priority = base_decorative_sprite_priority,
        width = 109,
        height = 69,
        shift = util.by_pixel(7.25, -3.25),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-11.png",
        priority = base_decorative_sprite_priority,
        width = 93,
        height = 70,
        shift = util.by_pixel(5.75, -4.5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-12.png",
        priority = base_decorative_sprite_priority,
        width = 107,
        height = 74,
        shift = util.by_pixel(7.75, -5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-13.png",
        priority = base_decorative_sprite_priority,
        width = 114,
        height = 70,
        shift = util.by_pixel(12, -4.5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-14.png",
        priority = base_decorative_sprite_priority,
        width = 89,
        height = 71,
        shift = util.by_pixel(3.75, -7.25),
        scale = 0.5
      }
    }
}
}


local fuchsia_pita = util.table.deepcopy(data.raw["item"]["stone-wall"])
fuchsia_pita.type = "item"
fuchsia_pita.name = "fuchsia-pita"
fuchsia_pita.icon = "__terraforming_age__/graphics/icons/fuchsia-pita-icon-sized.png"
fuchsia_pita.icon_size = 110
fuchsia_pita.localised_name = {"item-name.fuchsia-pita"}
fuchsia_pita.pictures = {
   {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-00.png",
        priority = base_decorative_sprite_priority,
        width = 152,
        height = 98,
        shift = util.by_pixel(10.5, -7.5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-01.png",
        priority = base_decorative_sprite_priority,
        width = 146,
        height = 109,
        shift = util.by_pixel(13, -6.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/fuchsia-pita/fuchsia-pita-02.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 82,
        shift = util.by_pixel(10.75, -7.5),
        scale = 0.5
      }
}
fuchsia_pita.subgroup = "nauvis-agriculture"
fuchsia_pita.order = "as"
fuchsia_pita.place_result = "fuchsia-pita-placable"
fuchsia_pita.stack_size = 200
fuchsia_pita.weight = 10 * kg
fuchsia_pita.fuel_category = "chemical"
fuchsia_pita.fuel_value = "100kJ"

data:extend({fuchsia_pita})

data:extend{
    {
    type = "recipe",
    name = "fuchsia-pita-recipe",
    icon = "__terraforming_age__/graphics/icons/fuchsia-pita-icon-sized.png",
	icon_size = 110,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "as",
    enabled = false,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "fuchsia-pita", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}





--Vulcanus pita





data:extend{
	{
	name = "vulcanus-pita-placable",
	type = "tree",
	icons = {
        {icon = "__terraforming_age__/graphics/icons/red-pita-icon-sized.png", icon_size = 120, scale = 0.8, tint=red_pita_tint},
	},
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.vulcanus-pita-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "vulcanus-pita", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {
      --rpita
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-00.png",
        priority = base_decorative_sprite_priority,
        width = 152,
        height = 98,
        shift = util.by_pixel(10.5, -7.5),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-01.png",
        priority = base_decorative_sprite_priority,
        width = 146,
        height = 109,
        shift = util.by_pixel(13, -6.75),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-02.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 82,
        shift = util.by_pixel(10.75, -7.5),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-03.png",
        priority = base_decorative_sprite_priority,
        width = 118,
        height = 84,
        shift = util.by_pixel(9.5, -5),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-04.png",
        priority = base_decorative_sprite_priority,
        width = 149,
        height = 99,
        shift = util.by_pixel(13.75, -7.75),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-05.png",
        priority = base_decorative_sprite_priority,
        width = 142,
        height = 93,
        shift = util.by_pixel(13, -8.25),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-06.png",
        priority = base_decorative_sprite_priority,
        width = 177,
        height = 106,
        shift = util.by_pixel(8.25, -5),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-07.png",
        priority = base_decorative_sprite_priority,
        width = 167,
        height = 120,
        shift = util.by_pixel(10.25, -6.5),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-08.png",
        priority = base_decorative_sprite_priority,
        width = 168,
        height = 128,
        shift = util.by_pixel(10.5, -6),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-09.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 85,
        shift = util.by_pixel(4.25, -7.25),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-10.png",
        priority = base_decorative_sprite_priority,
        width = 109,
        height = 69,
        shift = util.by_pixel(7.25, -3.25),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-11.png",
        priority = base_decorative_sprite_priority,
        width = 93,
        height = 70,
        shift = util.by_pixel(5.75, -4.5),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-12.png",
        priority = base_decorative_sprite_priority,
        width = 107,
        height = 74,
        shift = util.by_pixel(7.75, -5),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-13.png",
        priority = base_decorative_sprite_priority,
        width = 114,
        height = 70,
        shift = util.by_pixel(12, -4.5),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-14.png",
        priority = base_decorative_sprite_priority,
        width = 89,
        height = 71,
        shift = util.by_pixel(3.75, -7.25),
        scale = 0.5,
        tint = red_pita_tint
      }
    }
}
}


local vulcanus_pita = util.table.deepcopy(data.raw["item"]["stone-wall"])
vulcanus_pita.type = "item"
vulcanus_pita.name = "vulcanus-pita"
vulcanus_pita.icons = {
        {icon = "__terraforming_age__/graphics/icons/red-pita-icon-sized.png", icon_size = 120, scale = 0.8, tint=red_pita_tint},
}
vulcanus_pita.localised_name = {"item-name.vulcanus-pita"}
vulcanus_pita.pictures = {
    {
        filename = "__base__/graphics/decorative/red-pita/red-pita-00.png",
        priority = base_decorative_sprite_priority,
        width = 152,
        height = 98,
        shift = util.by_pixel(10.5, -7.5),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-01.png",
        priority = base_decorative_sprite_priority,
        width = 146,
        height = 109,
        shift = util.by_pixel(13, -6.75),
        scale = 0.5,
        tint = red_pita_tint
      },
      {
        filename = "__base__/graphics/decorative/red-pita/red-pita-02.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 82,
        shift = util.by_pixel(10.75, -7.5),
        scale = 0.5,
        tint = red_pita_tint
      },
}
vulcanus_pita.subgroup = "nauvis-agriculture"
vulcanus_pita.order = "as"
vulcanus_pita.place_result = "vulcanus-pita-placable"
vulcanus_pita.stack_size = 200
vulcanus_pita.weight = 10 * kg
vulcanus_pita.fuel_category = "chemical"
vulcanus_pita.fuel_value = "100kJ"

data:extend({vulcanus_pita})

data:extend{
    {
    type = "recipe",
    name = "vulcanus-pita-recipe",
    icons = {
        {icon = "__terraforming_age__/graphics/icons/red-pita-icon-sized.png", icon_size = 120, scale = 0.8, tint=red_pita_tint},
	},
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "as",
    enabled = false,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "vulcanus-pita", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}




--Green Cups


data:extend{
	{
	name = "green-cups-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/green-cups-icon-sized.png",
	icon_size = 100,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.green-cups-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "green-cups", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures = util.spritesheets_to_pictures({{path = "__space-age__/graphics/decorative/green-cup/green-cup", frame_count = 14}}),
}
}


local green_cups = util.table.deepcopy(data.raw["item"]["stone-wall"])
green_cups.type = "item"
green_cups.name = "green-cups"
green_cups.icon = "__terraforming_age__/graphics/icons/green-cups-icon-sized.png"
green_cups.icon_size = 100
green_cups.localised_name = {"item-name.green-cups"}
green_cups.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/green-cups-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 100,
        height = 100,
        shift = util.by_pixel(11.25, -5.5),
        scale = 0.5
      },
	
}
green_cups.subgroup = "nauvis-agriculture"
green_cups.order = "al"
green_cups.place_result = "green-cups-placable"
green_cups.stack_size = 200
green_cups.weight = 10 * kg
green_cups.fuel_category = "chemical"
green_cups.fuel_value = "100kJ"

data:extend({green_cups})

data:extend{
    {
    type = "recipe",
    name = "green-cups-recipe",
    icon = "__terraforming_age__/graphics/icons/green-cups-icon-sized.png",
	icon_size = 100,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "al",
    enabled = false,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "green-cups", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}


--Garballo



data:extend{
	{
	name = "garballo-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/garballo-icon-sized.png",
	icon_size = 40,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.garballo-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "garballo", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {
      --garballo
      {
        filename = "__base__/graphics/decorative/garballo/garballo-00.png",
        priority = base_decorative_sprite_priority,
        width = 59,
        height = 45,
        shift = util.by_pixel(10.25, -6.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-01.png",
        priority = base_decorative_sprite_priority,
        width = 55,
        height = 49,
        shift = util.by_pixel(-1.25, -8.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-02.png",
        priority = base_decorative_sprite_priority,
        width = 54,
        height = 48,
        shift = util.by_pixel(7, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-03.png",
        priority = base_decorative_sprite_priority,
        width = 76,
        height = 49,
        shift = util.by_pixel(2.5, -5.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-04.png",
        priority = base_decorative_sprite_priority,
        width = 64,
        height = 47,
        shift = util.by_pixel(3, -4.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-05.png",
        priority = base_decorative_sprite_priority,
        width = 61,
        height = 52,
        shift = util.by_pixel(0.25, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-06.png",
        priority = base_decorative_sprite_priority,
        width = 60,
        height = 63,
        shift = util.by_pixel(2.5, -9.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-07.png",
        priority = base_decorative_sprite_priority,
        width = 69,
        height = 54,
        shift = util.by_pixel(10.75, -6.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-08.png",
        priority = base_decorative_sprite_priority,
        width = 61,
        height = 60,
        shift = util.by_pixel(1.75, -10),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-09.png",
        priority = base_decorative_sprite_priority,
        width = 64,
        height = 57,
        shift = util.by_pixel(3, -5.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-10.png",
        priority = base_decorative_sprite_priority,
        width = 87,
        height = 65,
        shift = util.by_pixel(6.25, -6.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-11.png",
        priority = base_decorative_sprite_priority,
        width = 85,
        height = 58,
        shift = util.by_pixel(4.75, -3),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-12.png",
        priority = base_decorative_sprite_priority,
        width = 69,
        height = 65,
        shift = util.by_pixel(1.75, -4.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-13.png",
        priority = base_decorative_sprite_priority,
        width = 49,
        height = 45,
        shift = util.by_pixel(8.75, -3.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-14.png",
        priority = base_decorative_sprite_priority,
        width = 48,
        height = 48,
        shift = util.by_pixel(0, -6),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-15.png",
        priority = base_decorative_sprite_priority,
        width = 72,
        height = 54,
        shift = util.by_pixel(10, -8),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-16.png",
        priority = base_decorative_sprite_priority,
        width = 79,
        height = 56,
        shift = util.by_pixel(0.25, -5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-17.png",
        priority = base_decorative_sprite_priority,
        width = 69,
        height = 58,
        shift = util.by_pixel(9.75, -10),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-18.png",
        priority = base_decorative_sprite_priority,
        width = 39,
        height = 33,
        shift = util.by_pixel(1.25, -3.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-19.png",
        priority = base_decorative_sprite_priority,
        width = 33,
        height = 35,
        shift = util.by_pixel(1.25, -4.25),
        scale = 0.5
      }
    }
}
}


local garballo = util.table.deepcopy(data.raw["item"]["stone-wall"])
garballo.type = "item"
garballo.name = "garballo"
garballo.icon = "__terraforming_age__/graphics/icons/garballo-icon-sized.png"
garballo.icon_size = 40
garballo.localised_name = {"item-name.garballo"}
garballo.pictures = {
   {
        filename = "__base__/graphics/decorative/garballo/garballo-12.png",
        priority = base_decorative_sprite_priority,
        width = 69,
        height = 65,
        shift = util.by_pixel(1.75, -4.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-13.png",
        priority = base_decorative_sprite_priority,
        width = 49,
        height = 45,
        shift = util.by_pixel(8.75, -3.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/garballo/garballo-14.png",
        priority = base_decorative_sprite_priority,
        width = 48,
        height = 48,
        shift = util.by_pixel(0, -6),
        scale = 0.5
      },
}
garballo.subgroup = "nauvis-agriculture"
garballo.order = "ar"
garballo.place_result = "garballo-placable"
garballo.stack_size = 200
garballo.weight = 10 * kg
garballo.fuel_category = "chemical"
garballo.fuel_value = "100kJ"

data:extend({garballo})

data:extend{
    {
    type = "recipe",
    name = "garballo-recipe",
    icon = "__terraforming_age__/graphics/icons/garballo-icon-sized.png",
	icon_size = 40,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "ar",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "garballo", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}



--Wispy Lichen


data:extend{
	{
	name = "wispy-lichen-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/wispy-lichen-icon-sized.png",
	icon_size = 60,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.wispy-lichen-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "wispy-lichen", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {
      --gAst
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-00.png",
        priority = base_decorative_sprite_priority,
        width = 120,
        height = 80,
        shift = util.by_pixel(5, -4),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-01.png",
        priority = base_decorative_sprite_priority,
        width = 130,
        height = 95,
        shift = util.by_pixel(1, -5.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-02.png",
        priority = base_decorative_sprite_priority,
        width = 122,
        height = 76,
        shift = util.by_pixel(0, 1),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-03.png",
        priority = base_decorative_sprite_priority,
        width = 121,
        height = 75,
        shift = util.by_pixel(5.75, -0.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-04.png",
        priority = base_decorative_sprite_priority,
        width = 85,
        height = 77,
        shift = util.by_pixel(3.75, -3.25),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-05.png",
        priority = base_decorative_sprite_priority,
        width = 132,
        height = 77,
        shift = util.by_pixel(-0.5, -1.25),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-06.png",
        priority = base_decorative_sprite_priority,
        width = 84,
        height = 92,
        shift = util.by_pixel(3, -4),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-07.png",
        priority = base_decorative_sprite_priority,
        width = 118,
        height = 79,
        shift = util.by_pixel(6, -2.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-08.png",
        priority = base_decorative_sprite_priority,
        width = 104,
        height = 78,
        shift = util.by_pixel(3.5, 0.5),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-09.png",
        priority = base_decorative_sprite_priority,
        width = 88,
        height = 61,
        shift = util.by_pixel(-1, -2.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-10.png",
        priority = base_decorative_sprite_priority,
        width = 89,
        height = 63,
        shift = util.by_pixel(2.75, -9.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-11.png",
        priority = base_decorative_sprite_priority,
        width = 91,
        height = 58,
        shift = util.by_pixel(13.75, -1),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-12.png",
        priority = base_decorative_sprite_priority,
        width = 90,
        height = 64,
        shift = util.by_pixel(-7.5, 2),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-13.png",
        priority = base_decorative_sprite_priority,
        width = 89,
        height = 73,
        shift = util.by_pixel(4.25, -4.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-14.png",
        priority = base_decorative_sprite_priority,
        width = 78,
        height = 56,
        shift = util.by_pixel(1, -3),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-15.png",
        priority = base_decorative_sprite_priority,
        width = 85,
        height = 51,
        shift = util.by_pixel(3.25, -0.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-16.png",
        priority = base_decorative_sprite_priority,
        width = 92,
        height = 71,
        shift = util.by_pixel(8, -1.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-17.png",
        priority = base_decorative_sprite_priority,
        width = 90,
        height = 65,
        shift = util.by_pixel(3, -0.25),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-18.png",
        priority = base_decorative_sprite_priority,
        width = 117,
        height = 69,
        shift = util.by_pixel(4.25, -4.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-19.png",
        priority = base_decorative_sprite_priority,
        width = 82,
        height = 64,
        shift = util.by_pixel(0.5, -2),
        scale = 0.5
      }
    }
}
}


local wispy_lichen = util.table.deepcopy(data.raw["item"]["stone-wall"])
wispy_lichen.type = "item"
wispy_lichen.name = "wispy-lichen"
wispy_lichen.icon = "__terraforming_age__/graphics/icons/wispy-lichen-icon-sized.png"
wispy_lichen.icon_size = 60
wispy_lichen.localised_name = {"item-name.wispy-lichen"}
wispy_lichen.pictures = {
   {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-00.png",
        priority = base_decorative_sprite_priority,
        width = 120,
        height = 80,
        shift = util.by_pixel(5, -4),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-01.png",
        priority = base_decorative_sprite_priority,
        width = 130,
        height = 95,
        shift = util.by_pixel(1, -5.75),
        scale = 0.5
      },
      {
        filename = "__space-age__/graphics/decorative/wispy-lichen/wispy-lichen-02.png",
        priority = base_decorative_sprite_priority,
        width = 122,
        height = 76,
        shift = util.by_pixel(0, 1),
        scale = 0.5
      },
}
wispy_lichen.subgroup = "nauvis-agriculture"
wispy_lichen.order = "aw"
wispy_lichen.place_result = "wispy-lichen-placable"
wispy_lichen.stack_size = 200
wispy_lichen.weight = 10 * kg
wispy_lichen.fuel_category = "chemical"
wispy_lichen.fuel_value = "100kJ"

data:extend({wispy_lichen})

data:extend{
    {
    type = "recipe",
    name = "wispy-lichen-recipe",
    icon = "__terraforming_age__/graphics/icons/wispy-lichen-icon-sized.png",
	icon_size = 60,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "aw",
    enabled = false,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "wispy-lichen", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}






--Volcanic Pebbles

data:extend{
	{
	name = "volcanic-pebbles-placable",
	type = "simple-entity",
	icon = "__terraforming_age__/graphics/icons/volcanic-pebbles-icon-sized.png",
	icon_size = 64,
	flags = plant_flags,
	max_health = 10,
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_mask = {
	layers = {
        doodad = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.volcanic-pebbles-placable"
	  },
	minable =
		{
		  mining_particle = "stone-particle",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "volcanic-pebbles", amount = 1}
		  },
		},
	pictures =
    {
      {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-01.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-02.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-03.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-04.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-05.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-06.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-07.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-08.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
    }
}
}


local volcanic_pebbles = util.table.deepcopy(data.raw["item"]["stone-wall"])
volcanic_pebbles.type = "item"
volcanic_pebbles.name = "volcanic-pebbles"
volcanic_pebbles.icon = "__terraforming_age__/graphics/icons/volcanic-pebbles-icon-sized.png"
volcanic_pebbles.icon_size = 64
volcanic_pebbles.localised_name = {"item-name.volcanic-pebbles"}
volcanic_pebbles.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/volcanic-pebbles-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 64,
        height = 64,
        scale = 0.4
      },
}
volcanic_pebbles.subgroup = "nauvis-agriculture"
volcanic_pebbles.order = "az"
volcanic_pebbles.place_result = "volcanic-pebbles-placable"
volcanic_pebbles.stack_size = 200
volcanic_pebbles.weight = 10 * kg

data:extend({volcanic_pebbles})

data:extend{
    {
    type = "recipe",
    name = "volcanic-pebbles-recipe",
    icon = "__terraforming_age__/graphics/icons/volcanic-pebbles-icon-sized.png",
	icon_size = 64,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "az",
    enabled = false,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "stone", amount = 1}},
    results =
    {
      {type = "item", name = "volcanic-pebbles", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}

--Nauvis Stone pebbles



data:extend{
	{
	name = "stone-pebbles-placable",
	type = "simple-entity",
	icon = "__terraforming_age__/graphics/icons/stone-pebbles-icon-sized.png",
	icon_size = 64,
	flags = plant_flags,
	max_health = 10,
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.3, -0.3}, {0.3, 0.3}},
	collision_mask = {
	layers = {
        doodad = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.stone-pebbles-placable"
	  },
	minable =
		{
		  mining_particle = "stone-particle",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "stone-pebbles", amount = 1}
		  },
		},
	pictures =
    {
      {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-01.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=stone_tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-02.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=stone_tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-03.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=stone_tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-04.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=stone_tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-05.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=stone_tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-06.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=stone_tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-07.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=stone_tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
	  {
        filename = "__space-age__/graphics/decorative/tiny-volcanic-rock-cluster/tiny-volcanic-rock-cluster-08.png",
        priority = base_decorative_sprite_priority,
        width = 128,
        height = 128,
        pivot = { 0.0, 2.0 },
        scale = 0.5,
		tint=stone_tintable_rock_tint,
		tint_as_overlay=true,
		render_layer = "decorative",
      },
    }
}
}


local stone_pebbles = util.table.deepcopy(data.raw["item"]["stone-wall"])
stone_pebbles.type = "item"
stone_pebbles.name = "stone-pebbles"
stone_pebbles.icon = "__terraforming_age__/graphics/icons/stone-pebbles-icon-sized.png"
stone_pebbles.icon_size = 64
stone_pebbles.localised_name = {"item-name.stone-pebbles"}
stone_pebbles.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/stone-pebbles-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 64,
        height = 64,
        scale = 0.4
      },
}
stone_pebbles.subgroup = "nauvis-agriculture"
stone_pebbles.order = "az]"
stone_pebbles.place_result = "stone-pebbles-placable"
stone_pebbles.stack_size = 200
stone_pebbles.weight = 10 * kg

data:extend({stone_pebbles})

data:extend{
    {
    type = "recipe",
    name = "stone-pebbles-recipe",
    icon = "__terraforming_age__/graphics/icons/stone-pebbles-icon-sized.png",
	icon_size = 64,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "az",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "stone", amount = 1}},
    results =
    {
      {type = "item", name = "stone-pebbles", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}





---Knobby Roots



data:extend{
	{
	name = "knobbly-roots-placable",
	type = "simple-entity",
	icon = "__terraforming_age__/graphics/icons/knobbly-roots-icon-sized.png",
	icon_size = 100,
	flags = plant_flags,
	max_health = 10,
	selection_box = {{-2.2, -2.2}, {2.2, 2.2}},
	collision_box = {{-1.0, -1.0}, {1.0, 1.0}},
	collision_mask = {
	layers = {
        doodad = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.knobbly-roots-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "knobbly-roots", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
	pictures = split_sheet(
      "__space-age__/graphics/decorative/gleba-cliff-roots/gleba-cliff-roots.png",
      256, 256,        
      24,            
      8,            
      util.by_pixel(0, 0),
	  "decorative"
    )
}
}


local knobbly_roots = util.table.deepcopy(data.raw["item"]["stone-wall"])
knobbly_roots.type = "item"
knobbly_roots.name = "knobbly-roots"
knobbly_roots.icon = "__terraforming_age__/graphics/icons/knobbly-roots-icon-sized.png"
knobbly_roots.icon_size = 100
knobbly_roots.localised_name = {"item-name.knobbly-roots"}
knobbly_roots.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/knobbly-roots-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 100,
        height = 100,
        scale = 0.4
      },
}
knobbly_roots.subgroup = "nauvis-agriculture"
knobbly_roots.order = "ay"
knobbly_roots.place_result = "knobbly-roots-placable"
knobbly_roots.stack_size = 200
knobbly_roots.weight = 10 * kg

data:extend({knobbly_roots})

data:extend{
    {
    type = "recipe",
    name = "knobbly-roots-recipe",
    icon = "__terraforming_age__/graphics/icons/knobbly-roots-icon-sized.png",
	icon_size = 100,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "ay",
    enabled = false,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    results =
    {
      {type = "item", name = "knobbly-roots", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}



--Orange Roots


data:extend{
	{
	name = "knobbly-orange-roots-placable",
	type = "simple-entity",
	icon = "__terraforming_age__/graphics/icons/knobbly-orange-roots-icon-sized.png",
	icon_size = 100,
	flags = plant_flags,
	max_health = 10,
	selection_box = {{-2.2, -2.2}, {2.2, 2.2}},
	collision_box = {{-1.0, -1.0}, {1.0, 1.0}},
	collision_mask = {
	layers = {
        doodad = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.knobbly-orange-roots-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "knobbly-orange-roots", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
	pictures = split_sheet(
      "__space-age__/graphics/decorative/gleba-cliff-roots-orange/gleba-cliff-roots-orange.png",
      256, 256,        
      24,            
      8,            
      util.by_pixel(0, 0),
	  "decorative"
    )
}
}


local knobbly_orange_roots = util.table.deepcopy(data.raw["item"]["stone-wall"])
knobbly_orange_roots.type = "item"
knobbly_orange_roots.name = "knobbly-orange-roots"
knobbly_orange_roots.icon = "__terraforming_age__/graphics/icons/knobbly-orange-roots-icon-sized.png"
knobbly_orange_roots.icon_size = 100
knobbly_orange_roots.localised_name = {"item-name.knobbly-orange-roots"}
knobbly_orange_roots.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/knobbly-orange-roots-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 100,
        height = 100,
        scale = 0.4
      },
}
knobbly_orange_roots.subgroup = "nauvis-agriculture"
knobbly_orange_roots.order = "ay"
knobbly_orange_roots.place_result = "knobbly-orange-roots-placable"
knobbly_orange_roots.stack_size = 200
knobbly_orange_roots.weight = 10 * kg

data:extend({knobbly_orange_roots})

data:extend{
    {
    type = "recipe",
    name = "knobbly-orange-roots-recipe",
    icon = "__terraforming_age__/graphics/icons/knobbly-orange-roots-icon-sized.png",
	icon_size = 100,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "ay",
    enabled = false,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    results =
    {
      {type = "item", name = "knobbly-orange-roots", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}








--Green Hairy Grass


data:extend{
	{
	name = "green-hairy-grass-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/green-hairy-grass-icon-sized.png",
	icon_size = 120,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.green-hairy-grass-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "green-hairy-grass", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {
      --hairyGreen
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-13.png",
        priority = base_decorative_sprite_priority,
        width = 79,
        height = 52,
        shift = util.by_pixel(4.25, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-14.png",
        priority = base_decorative_sprite_priority,
        width = 80,
        height = 41,
        shift = util.by_pixel(6.5, -3.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-15.png",
        priority = base_decorative_sprite_priority,
        width = 72,
        height = 68,
        shift = util.by_pixel(3.5, -4.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-16.png",
        priority = base_decorative_sprite_priority,
        width = 73,
        height = 39,
        shift = util.by_pixel(1.75, -3.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-17.png",
        priority = base_decorative_sprite_priority,
        width = 59,
        height = 47,
        shift = util.by_pixel(4.25, -3.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-18.png",
        priority = base_decorative_sprite_priority,
        width = 49,
        height = 29,
        shift = util.by_pixel(5.75, -3.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-19.png",
        priority = base_decorative_sprite_priority,
        width = 91,
        height = 48,
        shift = util.by_pixel(6.75, -2),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-06.png",
        priority = base_decorative_sprite_priority,
        width = 102,
        height = 90,
        shift = util.by_pixel(9, -3.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-07.png",
        priority = base_decorative_sprite_priority,
        width = 122,
        height = 67,
        shift = util.by_pixel(9, -3.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-08.png",
        priority = base_decorative_sprite_priority,
        width = 101,
        height = 63,
        shift = util.by_pixel(0.75, -4.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-09.png",
        priority = base_decorative_sprite_priority,
        width = 82,
        height = 77,
        shift = util.by_pixel(6.5, -6.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-10.png",
        priority = base_decorative_sprite_priority,
        width = 109,
        height = 76,
        shift = util.by_pixel(5.75, -4.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-11.png",
        priority = base_decorative_sprite_priority,
        width = 84,
        height = 52,
        shift = util.by_pixel(4.5, -5.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-12.png",
        priority = base_decorative_sprite_priority,
        width = 66,
        height = 60,
        shift = util.by_pixel(7, -6),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-00.png",
        priority = base_decorative_sprite_priority,
        width = 147,
        height = 118,
        shift = util.by_pixel(8.75, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-01.png",
        priority = base_decorative_sprite_priority,
        width = 153,
        height = 91,
        shift = util.by_pixel(9.75, -3.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-02.png",
        priority = base_decorative_sprite_priority,
        width = 158,
        height = 96,
        shift = util.by_pixel(5, -1),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-03.png",
        priority = base_decorative_sprite_priority,
        width = 172,
        height = 144,
        shift = util.by_pixel(3, -2),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-04.png",
        priority = base_decorative_sprite_priority,
        width = 161,
        height = 73,
        shift = util.by_pixel(4.75, -3.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-hairy-grass/green-hairy-grass-05.png",
        priority = base_decorative_sprite_priority,
        width = 119,
        height = 72,
        shift = util.by_pixel(3.75, -4),
        scale = 0.5
      },

    }
}
}


local green_hairy_grass = util.table.deepcopy(data.raw["item"]["stone-wall"])
green_hairy_grass.type = "item"
green_hairy_grass.name = "green-hairy-grass"
green_hairy_grass.icon = "__terraforming_age__/graphics/icons/green-hairy-grass-icon-sized.png"
green_hairy_grass.icon_size = 120
green_hairy_grass.localised_name = {"item-name.green-hairy-grass"}
green_hairy_grass.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/green-hairy-grass-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 120,
        height = 120,
        shift = util.by_pixel(5, -4),
        scale = 0.5
      }
}
green_hairy_grass.subgroup = "nauvis-agriculture"
green_hairy_grass.order = "axa"
green_hairy_grass.place_result = "green-hairy-grass-placable"
green_hairy_grass.stack_size = 200
green_hairy_grass.weight = 10 * kg
green_hairy_grass.fuel_category = "chemical"
green_hairy_grass.fuel_value = "100kJ"

data:extend({green_hairy_grass})

data:extend{
    {
    type = "recipe",
    name = "green-hairy-grass-recipe",
    icon = "__terraforming_age__/graphics/icons/green-hairy-grass-icon-sized.png",
	icon_size = 120,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "axa",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "green-hairy-grass", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}



--Green small grass


data:extend{
	{
	name = "green-small-grass-placable",
	type = "tree",
	icon = "__terraforming_age__/graphics/icons/green-small-grass-icon-sized.png",
	icon_size = 100,
	flags = plant_flags,
	max_health = 10,
	map_generator_bounding_box = {{-0.5, -0.5}, {0.5, 0.5}},
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
	collision_mask = {
	layers = {
        object = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.green-small-grass-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "green-small-grass", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
    pictures =
    {
      --greenSmall
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-00.png",
        priority = base_decorative_sprite_priority,
        width = 122,
        height = 84,
        shift = util.by_pixel(6, -6),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-01.png",
        priority = base_decorative_sprite_priority,
        width = 101,
        height = 65,
        shift = util.by_pixel(1.25, 0.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-02.png",
        priority = base_decorative_sprite_priority,
        width = 86,
        height = 74,
        shift = util.by_pixel(3, -2.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-03.png",
        priority = base_decorative_sprite_priority,
        width = 106,
        height = 74,
        shift = util.by_pixel(-3, -4),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-04.png",
        priority = base_decorative_sprite_priority,
        width = 100,
        height = 67,
        shift = util.by_pixel(-2.5, -2.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-05.png",
        priority = base_decorative_sprite_priority,
        width = 116,
        height = 65,
        shift = util.by_pixel(-2, -3.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-06.png",
        priority = base_decorative_sprite_priority,
        width = 81,
        height = 70,
        shift = util.by_pixel(2.75, -3),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-07.png",
        priority = base_decorative_sprite_priority,
        width = 95,
        height = 54,
        shift = util.by_pixel(-3.25, -1.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-08.png",
        priority = base_decorative_sprite_priority,
        width = 91,
        height = 56,
        shift = util.by_pixel(-2.75, -2.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-09.png",
        priority = base_decorative_sprite_priority,
        width = 77,
        height = 54,
        shift = util.by_pixel(0.25, -1.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-10.png",
        priority = base_decorative_sprite_priority,
        width = 46,
        height = 33,
        shift = util.by_pixel(6, -1.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-small-grass/green-small-grass-11.png",
        priority = base_decorative_sprite_priority,
        width = 39,
        height = 26,
        shift = util.by_pixel(3.25, 0),
        scale = 0.5
      }
    }
}
}


local green_small_grass = util.table.deepcopy(data.raw["item"]["stone-wall"])
green_small_grass.type = "item"
green_small_grass.name = "green-small-grass"
green_small_grass.icon = "__terraforming_age__/graphics/icons/green-small-grass-icon-sized.png"
green_small_grass.icon_size = 100
green_small_grass.localised_name = {"item-name.green-small-grass"}
green_small_grass.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/green-small-grass-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 100,
        height = 100,
        shift = util.by_pixel(5, -4),
        scale = 0.5
      },
}
green_small_grass.subgroup = "nauvis-agriculture"
green_small_grass.order = "axb"
green_small_grass.place_result = "green-small-grass-placable"
green_small_grass.stack_size = 200
green_small_grass.weight = 10 * kg
green_small_grass.fuel_category = "chemical"
green_small_grass.fuel_value = "100kJ"

data:extend({green_small_grass})

data:extend{
    {
    type = "recipe",
    name = "green-small-grass-recipe",
    icon = "__terraforming_age__/graphics/icons/green-small-grass-icon-sized.png",
	icon_size = 100,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "axb",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    surface_conditions =
    { -- tree seeds can only be planted on nauvis
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    },
    results =
    {
      {type = "item", name = "green-small-grass", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}


--Green Carpet grass


data:extend{
	{
	name = "green-carpet-grass-placable",
	type = "simple-entity",
	icon = "__terraforming_age__/graphics/icons/green-carpet-grass-icon-sized.png",
	icon_size = 120,
	flags = plant_flags,
	max_health = 10,
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.4, -0.4}, {0.4, 0.4}},
	collision_mask = {
	layers = {
        doodad = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.green-carpet-grass-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "green-carpet-grass", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
	pictures =
    {
      --greenCarpet
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-08.png",
        priority = base_decorative_sprite_priority,
        width = 252,
        height = 241,
        shift = util.by_pixel(-4, 12.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-09.png",
        priority = base_decorative_sprite_priority,
        width = 260,
        height = 135,
        shift = util.by_pixel(0, 9.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-10.png",
        priority = base_decorative_sprite_priority,
        width = 272,
        height = 290,
        shift = util.by_pixel(5, -7.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-11.png",
        priority = base_decorative_sprite_priority,
        width = 267,
        height = 253,
        shift = util.by_pixel(0.75, -1.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-03.png",
        priority = base_decorative_sprite_priority,
        width = 282,
        height = 220,
        shift = util.by_pixel(2, -15.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-04.png",
        priority = base_decorative_sprite_priority,
        width = 264,
        height = 146,
        shift = util.by_pixel(2, -7.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-05.png",
        priority = base_decorative_sprite_priority,
        width = 235,
        height = 262,
        shift = util.by_pixel(4.25, 2),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-06.png",
        priority = base_decorative_sprite_priority,
        width = 260,
        height = 257,
        shift = util.by_pixel(-0.5, -6.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-07.png",
        priority = base_decorative_sprite_priority,
        width = 244,
        height = 255,
        shift = util.by_pixel(5.5, 2.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-00.png",
        priority = base_decorative_sprite_priority,
        width = 289,
        height = 292,
        shift = util.by_pixel(1.75, -3),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-01.png",
        priority = base_decorative_sprite_priority,
        width = 273,
        height = 264,
        shift = util.by_pixel(0.25, -0.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/green-carpet-grass/green-carpet-grass-02.png",
        priority = base_decorative_sprite_priority,
        width = 246,
        height = 185,
        shift = util.by_pixel(-4.5, 14.25),
        scale = 0.5
      }
    }
}
}


local green_carpet_grass = util.table.deepcopy(data.raw["item"]["stone-wall"])
green_carpet_grass.type = "item"
green_carpet_grass.name = "green-carpet-grass"
green_carpet_grass.icon = "__terraforming_age__/graphics/icons/green-carpet-grass-icon-sized.png"
green_carpet_grass.icon_size = 120
green_carpet_grass.localised_name = {"item-name.green-carpet-grass"}
green_carpet_grass.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/green-carpet-grass-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 120,
        height = 120,
        scale = 0.4
      },
}
green_carpet_grass.subgroup = "nauvis-agriculture"
green_carpet_grass.order = "axc"
green_carpet_grass.place_result = "green-carpet-grass-placable"
green_carpet_grass.stack_size = 200
green_carpet_grass.weight = 10 * kg

data:extend({green_carpet_grass})

data:extend{
    {
    type = "recipe",
    name = "green-carpet-grass-recipe",
    icon = "__terraforming_age__/graphics/icons/green-carpet-grass-icon-sized.png",
	icon_size = 120,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "axc",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    results =
    {
      {type = "item", name = "green-carpet-grass", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}


--Brown carpet grass



data:extend{
	{
	name = "brown-carpet-grass-placable",
	type = "simple-entity",
	icon = "__terraforming_age__/graphics/icons/brown-carpet-grass-icon-sized.png",
	icon_size = 120,
	flags = plant_flags,
	max_health = 10,
	selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
	collision_box = {{-0.4, -0.4}, {0.4, 0.4}},
	collision_mask = {
	layers = {
        doodad = true
      }
      --not_colliding_with_itself = true
	  },
	render_layer = "decorative",
	autoplace =
	{
	  probability_expression = 0,
	  tile_restriction = plantable_tiles,
	},
	localised_name = {
		"plant-name.brown-carpet-grass-placable"
	  },
	minable =
		{
		  mining_particle = "green-bush-mini-vegetation-particle-small-medium",
		  mining_time = 0.1,
		  results =
		  {
			{type = "item", name = "brown-carpet-grass", amount = 1}
		  },
		  mining_trigger =
		  {
			{
			  type = "direct",
			  action_delivery =
			  {
				{
				  type = "instant",
				  target_effects = leaf_sound_trigger
				}
			  }
			}
		  }
		},
	pictures =
    {
      --brownCarpet
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-06.png",
        priority = base_decorative_sprite_priority,
        width = 239,
        height = 220,
        shift = util.by_pixel(-1.25, -3.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-07.png",
        priority = base_decorative_sprite_priority,
        width = 241,
        height = 274,
        shift = util.by_pixel(6.25, -7),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-08.png",
        priority = base_decorative_sprite_priority,
        width = 266,
        height = 261,
        shift = util.by_pixel(3.5, 0.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-09.png",
        priority = base_decorative_sprite_priority,
        width = 265,
        height = 228,
        shift = util.by_pixel(10.25, -11.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-10.png",
        priority = base_decorative_sprite_priority,
        width = 288,
        height = 293,
        shift = util.by_pixel(4, 3.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-11.png",
        priority = base_decorative_sprite_priority,
        width = 269,
        height = 265,
        shift = util.by_pixel(4.25, -4.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-00.png",
        priority = base_decorative_sprite_priority,
        width = 211,
        height = 195,
        shift = util.by_pixel(2.25, 8.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-01.png",
        priority = base_decorative_sprite_priority,
        width = 248,
        height = 259,
        shift = util.by_pixel(0, -2.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-02.png",
        priority = base_decorative_sprite_priority,
        width = 258,
        height = 263,
        shift = util.by_pixel(1.5, -2.75),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-03.png",
        priority = base_decorative_sprite_priority,
        width = 283,
        height = 126,
        shift = util.by_pixel(5.25, -2.5),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-04.png",
        priority = base_decorative_sprite_priority,
        width = 152,
        height = 265,
        shift = util.by_pixel(0, -7.25),
        scale = 0.5
      },
      {
        filename = "__base__/graphics/decorative/brown-carpet-grass/brown-carpet-grass-05.png",
        priority = base_decorative_sprite_priority,
        width = 247,
        height = 216,
        shift = util.by_pixel(3.25, -1),
        scale = 0.5
      }
    }
}
}


local brown_carpet_grass = util.table.deepcopy(data.raw["item"]["stone-wall"])
brown_carpet_grass.type = "item"
brown_carpet_grass.name = "brown-carpet-grass"
brown_carpet_grass.icon = "__terraforming_age__/graphics/icons/brown-carpet-grass-icon-sized.png"
brown_carpet_grass.icon_size = 120
brown_carpet_grass.localised_name = {"item-name.brown-carpet-grass"}
brown_carpet_grass.pictures = {
   {
        filename = "__terraforming_age__/graphics/icons/brown-carpet-grass-icon-sized.png",
        priority = base_decorative_sprite_priority,
        width = 120,
        height = 120,
        scale = 0.4
      },
}
brown_carpet_grass.subgroup = "nauvis-agriculture"
brown_carpet_grass.order = "axd"
brown_carpet_grass.place_result = "brown-carpet-grass-placable"
brown_carpet_grass.stack_size = 200
brown_carpet_grass.weight = 10 * kg

data:extend({brown_carpet_grass})

data:extend{
    {
    type = "recipe",
    name = "brown-carpet-grass-recipe",
    icon = "__terraforming_age__/graphics/icons/brown-carpet-grass-icon-sized.png",
	icon_size = 120,
    category = "organic-or-assembling",
    subgroup = "nauvis-agriculture",
    order = "axd",
    enabled = true,
    allow_productivity = true,
    energy_required = 1,
    ingredients = {{type = "item", name = "wood", amount = 1}},
    results =
    {
      {type = "item", name = "brown-carpet-grass", amount = 5}
    },
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
      secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
    }
  }
}


local function terraGenerateTile(copy_tile, name_prefix, item_middle, name_suffix, image_icon, subgroup_item, seq)
	local splice_item_name = "" or splice_item_name
	if name_suffix == "" then
		splice_item_name = name_prefix .. "-" .. item_middle
	else
		splice_item_name = name_prefix .. "-" .. item_middle .. "-" .. name_suffix
	end
	
	local splice_tile_name = "" or splice_item_name
	
	if name_suffix == "" then
		splice_tile_name = name_prefix .. "-tile"
	else
		splice_tile_name = name_prefix .. "-tile-" .. name_suffix
	end
	
	local splice_item_recipe_name = splice_item_name .. "-recipe"
	local user_tile = table.deepcopy(copy_tile)
	user_tile.type     = "tile"
	user_tile.name     = splice_tile_name
	user_tile.minable = { mining_time = 0.1, result = splice_item_name }
	user_tile.order = seq
	user_tile.vehicle_friction_modifier = 0.5
	return {
	  user_tile,
	  {
		type = "item",
		name = splice_item_name,
		icon = image_icon,
		icon_size = 32,
		subgroup = subgroup_item,
		order = seq,
		stack_size = 100,

		place_as_tile = {
		  result = splice_tile_name,
		  condition_size = 1,
		  condition = {
			layers = {
			  water_tile=true
			}
		  }
		}
	  },
	  {
		type = "recipe",
		name = splice_item_recipe_name,
		icon = image_icon,
		icon_size = 32,
		category = "organic-or-assembling",
		subgroup = subgroup_item,
		order = seq,
		enabled = true,
		allow_productivity = true,
		energy_required = 1,
		ingredients = {{type = "item", name = "landfill", amount = 1}},
		results =
		{
		  {type = "item", name = splice_item_name, amount = 5}
		},
		auto_recycle = false,
		crafting_machine_tint =
		{
		  primary = {r = 0.442, g = 0.205, b = 0.090, a = 1.000}, -- #703416ff
		  secondary = {r = 1.000, g = 0.500, b = 0.000, a = 1.000}, -- #ff7f00ff
		}
	  }
	}

end



data:extend(terraGenerateTile(data.raw.tile["grass-1"], "grass", "seeds", "soft", "__terraforming_age__/graphics/icons/grass_seeds_icon.png", "nauvis-agriculture", "zza"))
data:extend(terraGenerateTile(data.raw.tile["grass-2"], "grass", "seeds", "fluffy", "__terraforming_age__/graphics/icons/grass_seeds_icon.png", "nauvis-agriculture", "zzb"))
data:extend(terraGenerateTile(data.raw.tile["grass-3"], "grass", "seeds", "patchy", "__terraforming_age__/graphics/icons/grass_seeds_icon.png", "nauvis-agriculture", "zzc"))
data:extend(terraGenerateTile(data.raw.tile["grass-4"], "grass", "seeds", "muddy", "__terraforming_age__/graphics/icons/grass_seeds_icon.png", "nauvis-agriculture", "zzd"))
data:extend(terraGenerateTile(data.raw.tile["dry-dirt"], "parched", "earth", "", "__terraforming_age__/graphics/icons/dirt_item_icon_sized.png", "nauvis-agriculture", "zzg"))
data:extend(terraGenerateTile(data.raw.tile["dirt-1"], "dry", "earth", "sandy", "__terraforming_age__/graphics/icons/dirt_item_icon_sized.png", "nauvis-agriculture", "zzh"))
data:extend(terraGenerateTile(data.raw.tile["dirt-2"], "dry", "earth", "semi-sandy", "__terraforming_age__/graphics/icons/dirt_item_icon_sized.png", "nauvis-agriculture", "zzi"))
data:extend(terraGenerateTile(data.raw.tile["dirt-3"], "dry", "earth", "moist", "__terraforming_age__/graphics/icons/dirt_item_icon_sized.png", "nauvis-agriculture", "zzj"))
data:extend(terraGenerateTile(data.raw.tile["dirt-4"], "dry", "earth", "coarse", "__terraforming_age__/graphics/icons/dirt_item_icon_sized.png", "nauvis-agriculture", "zzk"))
data:extend(terraGenerateTile(data.raw.tile["dirt-5"], "soil", "earth", "damp", "__terraforming_age__/graphics/icons/dirt_item_icon_sized.png", "nauvis-agriculture", "zzl"))
data:extend(terraGenerateTile(data.raw.tile["dirt-6"], "soil", "earth", "dense", "__terraforming_age__/graphics/icons/dirt_item_icon_sized.png", "nauvis-agriculture", "zzm"))
data:extend(terraGenerateTile(data.raw.tile["dirt-7"], "soil", "earth", "gritty", "__terraforming_age__/graphics/icons/dirt_item_icon_sized.png", "nauvis-agriculture", "zzn"))



