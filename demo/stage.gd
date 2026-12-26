class_name FxStage
extends Node3D
## A plain stage to look at the effects on: a floor, an evening sky and a figure of 120 cm.

var camera := Camera3D.new()
var figure := Node3D.new()


func _init() -> void:
	var world := WorldEnvironment.new()
	var air := Environment.new()
	var sky := Sky.new()
	var paint := ProceduralSkyMaterial.new()
	paint.sky_top_color = Color("2b2f57")
	paint.sky_horizon_color = Color("7d6a92")
	paint.ground_horizon_color = Color("6a5a80")
	paint.ground_bottom_color = Color("34304e")
	paint.sun_angle_max = 0.0
	sky.sky_material = paint
	air.background_mode = Environment.BG_SKY
	air.sky = sky
	air.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	air.ambient_light_color = Color("a79cc8")
	air.ambient_light_energy = 0.7
	world.environment = air
	add_child(world)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -130, 0)
	sun.light_color = Color("ffd9b0")
	sun.shadow_enabled = true
	add_child(sun)
	var floor_ := MeshInstance3D.new()
	var tiles := PlaneMesh.new()
	tiles.size = Vector2(600, 600)
	floor_.mesh = tiles
	floor_.material_override = _paint(Color("6f6390"))
	add_child(floor_)
	for i in range(-10, 11):
		for across in 2:
			var line := MeshInstance3D.new()
			var strip := PlaneMesh.new()
			strip.size = Vector2(40, 0.02) if across else Vector2(0.02, 40)
			line.mesh = strip
			line.position = Vector3(0, 0.003, i) if across else Vector3(i, 0.003, 0)
			line.material_override = _paint(Color("82759f"))
			add_child(line)
	var body := MeshInstance3D.new()
	var capsule := CapsuleMesh.new()
	capsule.radius = 0.20
	capsule.height = 0.80
	body.mesh = capsule
	body.position.y = 0.40
	body.material_override = _paint(Color("e98a5c"))
	figure.add_child(body)
	var head := MeshInstance3D.new()
	var ball := SphereMesh.new()
	ball.radius = 0.24
	ball.height = 0.48
	head.mesh = ball
	head.position.y = 0.96
	head.material_override = _paint(Color("f4d9bf"))
	figure.add_child(head)
	for x in [-0.09, 0.09]:
		var eye := MeshInstance3D.new()
		var dot := SphereMesh.new()
		dot.radius = 0.032
		dot.height = 0.064
		eye.mesh = dot
		eye.position = Vector3(x, 0.98, -0.222)
		eye.material_override = _paint(Color("2b2036"))
		figure.add_child(eye)
	add_child(figure)
	add_child(camera)
	camera.fov = 42
	look(4.0, 1.10)


## The camera stands to the side: the figure faces across the picture, to the left.
func look(far: float, high: float) -> void:
	camera.position = Vector3(-far, high + 0.35, 0).rotated(Vector3.UP, -0.10)
	camera.look_at_from_position(camera.position, Vector3.UP * (high - 0.30))


func turn(to_us: bool) -> Basis:
	return Basis.looking_at(Vector3(-1, 0, 0.12) if to_us else Vector3(0, 0, -1))


func _paint(color: Color) -> StandardMaterial3D:
	var made := StandardMaterial3D.new()
	made.albedo_color = color
	made.roughness = 1.0
	made.diffuse_mode = BaseMaterial3D.DIFFUSE_TOON
	made.specular_mode = BaseMaterial3D.SPECULAR_DISABLED
	return made
