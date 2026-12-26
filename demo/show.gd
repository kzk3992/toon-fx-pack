class_name FxShow
## How each effect is best shown: facing across the picture, and from how far.

const ACROSS := ["slash", "thrust", "parry", "laser_hit", "confetti", "shooting_star", "chest_open", "guide_trail", "kagome_behind", "brake", "step", "run", "wind", "drift", "tag_flee", "jump", "double_jump", "land_soft", "land_heavy"]
const WIDE := ["explosion", "fire_pillar", "water_column", "snowfall", "bolt", "tornado", "ground_crack", "gem_get", "key_get", "crown", "gears", "time_stop", "fireworks", "rainbow", "shooting_star", "embers", "falling_leaves", "rain", "area_open", "won", "change_nue", "kite_high", "kite_wind", "rope_undone", "mist_parts", "errand_done"]
const ALONE := ["portal", "campfire", "steam", "glint", "tornado", "explosion", "fire_pillar", "water_column"]        ## without the figure


static func set_up(stage: FxStage, id: String) -> void:
	var wide := id in WIDE
	stage.look(5.0 if wide else 3.7, 1.45 if wide else 1.05)
	stage.figure.basis = stage.turn(id not in ACROSS)
	stage.figure.position.y = 0.5 if id == "jet" else 0.0
	stage.figure.visible = id not in ALONE
