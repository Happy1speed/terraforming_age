
data.raw.recipe["wood-processing"].surface_conditions =
    { -- tree seeds can only be planted on nauvis (OR CAN THEY?)
      {
        property = "pressure",
        min = 800,
        max = 6000
      }
    }
data.raw["plant"]["tree-plant"].autoplace =
{
  probability_expression = 0,
  -- required to show agricultural tower plots
  tile_restriction =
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
}
data.raw["plant"]["tree-plant"].surface_conditions = { {property = "pressure", min = 800, max = 6000}}

table.insert(data.raw.technology["planet-discovery-fulgora"].effects, {
    recipe = "pink-gravewort-recipe",
    type = "unlock-recipe"
})

table.insert(data.raw.technology["planet-discovery-vulcanus"].effects, {
    recipe = "fuchsia-pita-recipe",
    type = "unlock-recipe"
})
table.insert(data.raw.technology["planet-discovery-vulcanus"].effects, {
    recipe = "vulcanus-pita-recipe",
    type = "unlock-recipe"
})

table.insert(data.raw.technology["planet-discovery-vulcanus"].effects, {
    recipe = "volcanic-pebbles-recipe",
    type = "unlock-recipe"
})

table.insert(data.raw.technology["planet-discovery-gleba"].effects, {
    recipe = "wispy-lichen-recipe",
    type = "unlock-recipe"
}
)

table.insert(data.raw.technology["planet-discovery-gleba"].effects, {
    recipe = "red-croton-recipe",
    type = "unlock-recipe"
}
)

table.insert(data.raw.technology["planet-discovery-gleba"].effects, {
    recipe = "green-cups-recipe",
    type = "unlock-recipe"
}
)
table.insert(data.raw.technology["planet-discovery-gleba"].effects, {
    recipe = "knobbly-orange-roots-recipe",
    type = "unlock-recipe"
}
)
table.insert(data.raw.technology["planet-discovery-gleba"].effects, {
    recipe = "knobbly-roots-recipe",
    type = "unlock-recipe"
}
)

table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-2-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-3-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-4-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-5-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-6-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-7-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-8-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-9-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-10-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-11-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-12-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-13-recipe", type = "unlock-recipe"})
table.insert(data.raw.technology["tree-seeding"].effects, { recipe = "tree-plant-14-recipe", type = "unlock-recipe"})