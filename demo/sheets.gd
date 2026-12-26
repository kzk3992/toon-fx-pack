extends SceneTree
## Writes effects as sprite sheets for other engines: 8 x 8 pictures on a clear ground, left to right, top to bottom.
## godot_console --path . --script res://demo/sheets.gd -- --out=<folder> [--from=65] [--part=1/2]
## An endless effect takes 4 seconds out of the middle; sheets.json tells the pictures a second of each.

const SIDE := 256
const COUNT := 64


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var out := "user://sheets"
	var from := 1
	var part := [1, 1]
	for a in OS.get_cmdline_user_args():
		var value := a.get_slice("=", 1)
		if a.begins_with("--out="): out = value
		elif a.begins_with("--from="): from = int(value)
		elif a.begins_with("--part="): part = [int(value.get_slice("/", 0)), int(value.get_slice("/", 1))]
	DirAccess.make_dir_recursive_absolute(out)
	var view := SubViewport.new()
	view.size = Vector2i(SIDE, SIDE)
	view.transparent_bg = true
	view.msaa_3d = Viewport.MSAA_4X
	view.own_world_3d = true
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(view)
	var camera := Camera3D.new()
	view.add_child(camera)
	camera.fov = 42
	# What is under the ground stays hidden, though the ground itself is not seen.
	var ground := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(60, 60)
	ground.mesh = plane
	var clear := Shader.new()
	clear.code = "shader_type spatial; render_mode unshaded, depth_draw_always; void fragment() { ALBEDO = vec3(0.0); ALPHA = 0.0; }"
	var paint := ShaderMaterial.new()
	paint.shader = clear
	paint.render_priority = -100
	ground.material_override = paint
	view.add_child(ground)
	var facts := {}
	var ids := ToonFxPack.names()
	for i in ids.size():
		if i + 1 < from or i % int(part[1]) != int(part[0]) - 1:
			continue
		var id := ids[i]
		var goes_on: bool = ToonFxPack.recipe_of(id).get("endless", false)
		var wide := id in FxShow.WIDE
		var far := 5.4 if wide else 4.0
		var high := 1.35 if wide else 1.0
		camera.look_at_from_position(Vector3(-far, high + 0.35, 0), Vector3.UP * (high - 0.10))
		var fx := ToonFxPack.new(id)
		fx.by_hand = true
		view.add_child(fx)
		fx.basis = Basis.looking_at(Vector3(0, 0, -1) if id in FxShow.ACROSS else Vector3(-1, 0, 0.01))
		var seconds := 4.0 if goes_on else fx.length
		var sheet := Image.create(SIDE * 8, SIDE * 8, false, Image.FORMAT_RGBA8)
		for n in COUNT:
			fx.show_at((n + 0.5) / COUNT * seconds + (5.0 if goes_on else 0.0))
			await process_frame
			await RenderingServer.frame_post_draw
			var shot := view.get_texture().get_image()
			shot.convert(Image.FORMAT_RGBA8)
			sheet.blit_rect(_loose(shot), Rect2i(0, 0, SIDE, SIDE), Vector2i(n % 8, n / 8) * SIDE)
		sheet.save_png("%s/%03d_%s.png" % [out, i + 1, id])
		facts[id] = { number = i + 1, title = ToonFxPack.recipe_of(id).title, pictures_a_second = snappedf(COUNT / seconds, 0.1), goes_on = goes_on, columns = 8, rows = 8 }
		fx.queue_free()
	var file := FileAccess.open("%s/sheets_%d.json" % [out, part[0]], FileAccess.WRITE)
	file.store_string(JSON.stringify(facts, "\t"))
	quit()


# The picture holds colours already multiplied by their alpha; a PNG wants them loose.
func _loose(shot: Image) -> Image:
	var bytes := shot.get_data()
	for i in range(0, bytes.size(), 4):
		var a := bytes[i + 3]
		if a > 0 and a < 255:
			for c in 3:
				bytes[i + c] = mini(255, bytes[i + c] * 255 / a)
	return Image.create_from_data(shot.get_width(), shot.get_height(), false, Image.FORMAT_RGBA8, bytes)
