extends SceneTree
## Films effects. godot_console --path . --resolution 960x540 --script res://demo/film.gd -- --out=<folder> [--only=a,b] [--from=65] [--part=1/2] [--sheet]
## Frames go to <folder>/<number>_<id>/0001.jpg at 30 a second; with --sheet six moments of each in one picture.

const FPS := 30


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var out := "user://film"
	var only: PackedStringArray = []
	var part := [1, 1]
	var from := 1
	var sheet := false
	for a in OS.get_cmdline_user_args():
		var value := a.get_slice("=", 1)
		if a.begins_with("--out="): out = value
		elif a.begins_with("--only="): only = value.split(",")
		elif a.begins_with("--from="): from = int(value)
		elif a.begins_with("--part="): part = [int(value.get_slice("/", 0)), int(value.get_slice("/", 1))]
		elif a == "--sheet": sheet = true
	var stage := FxStage.new()
	root.add_child(stage)
	var layer := CanvasLayer.new()
	root.add_child(layer)
	var name_ := Label.new()
	name_.position = Vector2(24, 14)
	name_.add_theme_font_size_override("font_size", 42)
	name_.add_theme_color_override("font_outline_color", Color("241a34"))
	name_.add_theme_constant_override("outline_size", 12)
	layer.add_child(name_)
	for i in 10: await process_frame
	var ids := ToonFxPack.names()
	for i in ids.size():
		var id := ids[i]
		if i + 1 < from or (only and id not in only) or i % int(part[1]) != int(part[0]) - 1:
			continue
		var recipe := ToonFxPack.recipe_of(id)
		var goes_on: bool = recipe.get("endless", false)
		FxShow.set_up(stage, id)
		name_.text = "%d  %s" % [i + 1, recipe.title]
		var fx := ToonFxPack.new(id)
		fx.by_hand = true
		root.add_child(fx)
		fx.basis = stage.figure.basis
		var seconds := clampf(fx.length, 3.0, 4.0) if goes_on else fx.length + 0.4
		var moments: Array = range(int(seconds * FPS))
		if sheet:
			moments = [0.06, 0.16, 0.30, 0.46, 0.64, 0.84].map(func(s: float) -> int: return int(s * fx.length * FPS))
		var folder := "%s/%03d_%s" % [out, i + 1, id]
		DirAccess.make_dir_recursive_absolute(out if sheet else folder)
		var tiles: Array[Image] = []
		for f: int in moments:
			fx.show_at(float(f) / FPS + (5.0 if goes_on else -0.15 if not sheet else 0.0))
			await process_frame
			await RenderingServer.frame_post_draw
			var shot := root.get_texture().get_image()
			if sheet:
				shot.resize(480, 270, Image.INTERPOLATE_BILINEAR)
				tiles.append(shot)
			else:
				shot.save_jpg("%s/%04d.jpg" % [folder, f + 1], 0.93)
		if sheet:
			var row := Image.create(480 * 6, 270, false, tiles[0].get_format())
			for n in 6: row.blit_rect(tiles[n], Rect2i(0, 0, 480, 270), Vector2i(480 * n, 0))
			row.save_jpg(folder + ".jpg", 0.9)
		fx.queue_free()
	quit()
