class_name ToonFxPack
extends Node3D
## Plays one toon effect out of ToonFxTownBook and ToonFxMoreBook: flat tones with a hard edge, drawn by toon_fx.gdshader.
## Everything moves in the shader; a playing effect costs one draw call for each of its layers and one number a frame.
##
##   ToonFxPack.burst(world, "land_heavy", feet)            once, and gone by itself
##   var aura := ToonFxPack.new("hiding"); hero.add_child(aura); aura.play()  ...  aura.stop()

signal ended

enum Shape { PUFF, RING, GLINT, STAR, ORB, STROKE, LEAF, SHIDE, NOTE, HEART, BANG, QUESTION, DROP, SPIRAL, FLAME, PAW, SANDAL, LANTERN, CLOTH, MIST, FOCUS, SPLASH, SLIP, GUST, HANAMARU, ANGER, ZED, FLOWER, FEATHER, KITE, BLOB, BULB,
	ARC, BOLT, SHARD, ROCK, CIRCLE, CELLS, COIN, GEM, SKULL, GEAR, RETICLE, BUTTERFLY, SNOW, BURST, CRACK, BUBBLE, PLUS, CHEVRON, RAINBOW, KEY, PIXEL, TWISTER, CLOCK, CROWN, CHEST }
## To the camera; along its way; flat on the ground; tumbling; upright.
enum Facing { CAMERA, WAY, GROUND, TUMBLE, UPRIGHT }
## Shrinks; is eaten away by holes (puffs only); is thinned out by its shape; fades.
enum Ending { SHRINK, HOLES, THIN, FADE }

const FAR := 1.0e6

static var _paints := {}
static var _meshes := {}
static var _square: QuadMesh
static var place_light := Color(0.95, 0.95, 0.95):      ## the light of the place, linear, on every effect that does not shine by itself
	set(value):
		place_light = value
		for paint: ShaderMaterial in _paints.values():
			paint.set_shader_parameter("place_light", Vector3(value.r, value.g, value.b))

var id: String
var length := 0.0               ## seconds until the last particle is gone; of an endless one, after stop()
var endless := false
var tint := Color(1, 1, 1, 0)   ## alpha is how much of the colour is taken on, such as the hero's own
var by_hand := false            ## the age is set with show_at only

var _layers: Array[MultiMeshInstance3D] = []
var _age := -1.0
var _until := FAR
var _once := false
var _who: Node3D             # whom it goes with
var _lift := 0.0
var _left := FAR


func _init(name_: String) -> void:
	id = name_
	physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
	process_priority = 6                 # after whoever it goes with has moved
	var recipe: Dictionary = recipe_of(name_)
	endless = recipe.get("endless", false)
	var order := 0
	for layer: Dictionary in recipe.layers:
		var part := MultiMeshInstance3D.new()
		part.multimesh = _mesh(name_, order, layer)
		part.material_override = _paint(name_, order, layer, endless)
		part.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		part.custom_aabb = AABB(Vector3(-5, -1.5, -5), Vector3(10, 9, 10))
		add_child(part)
		_layers.append(part)
		length = maxf(length, _high(layer.get("life", 0.8)) + (0.0 if endless else _high(layer.get("delay", 0.0))))
		order += 1
	hide()
	set_process(false)


static func recipe_of(name_: String) -> Dictionary:
	return ToonFxMoreBook.ALL[name_] if ToonFxMoreBook.ALL.has(name_) else ToonFxTownBook.ALL[name_]


func _ready() -> void:
	set_process(is_playing() and not by_hand)         # Godot turns it on by itself for whoever has a _process


## Every effect, the first 64 and the later ones, in the order of their numbers.
static func names() -> Array[String]:
	var out: Array[String] = []
	out.assign(ToonFxTownBook.ALL.keys() + ToonFxMoreBook.ALL.keys())
	return out


## Plays an effect once at a place in the world and frees it. yaw is a compass heading.
static func burst(world: Node, name_: String, at: Vector3, size := 1.0, yaw := 0.0, color := Color(1, 1, 1, 0)) -> ToonFxPack:
	var fx := ToonFxPack.new(name_)
	fx.top_level = true
	fx._once = true
	fx.tint = color
	world.add_child(fx)
	fx.global_transform = Transform3D(Basis(Vector3.UP, -deg_to_rad(yaw)).scaled(Vector3.ONE * size), at)
	fx.play()
	return fx


## Plays an effect that goes along with somebody, made for a hero of 120 cm: lift raises it for others. An endless one runs
## out after so many seconds, or on stop() if none are given. Frees itself.
static func on(who: Node3D, name_: String, lift := 0.0, seconds := FAR, size := 1.0, color := Color(1, 1, 1, 0)) -> ToonFxPack:
	var fx := ToonFxPack.new(name_)
	fx.top_level = true
	fx._once = true
	fx._who = who
	fx._lift = lift
	fx._left = seconds
	fx.tint = color
	who.add_child(fx)
	fx.scale = Vector3.ONE * size
	fx._go_along()
	fx.play()
	return fx


func _go_along() -> void:
	var now := _who.get_global_transform_interpolated()
	global_transform = Transform3D(now.basis.orthonormalized().scaled(Vector3.ONE * global_basis.x.length()), now.origin + Vector3.UP * _lift)


func play() -> void:
	_age = 0.0
	_until = FAR
	show()
	set_process(not by_hand)
	_put()


## Lets an endless effect run out.
func stop() -> void:
	if _age >= 0 and _until == FAR:
		_until = _age


func is_playing() -> bool:
	return _age >= 0


func show_at(age: float) -> void:
	_age = age
	show()
	_put()


func _process(dt: float) -> void:
	_age += dt
	if _who:
		_go_along()
		_left -= dt
		if _left <= 0:
			stop()
	if (not endless and _age > length) or _age > _until + length:
		_age = -1.0
		hide()
		set_process(false)
		ended.emit()
		if _once:
			queue_free()
		return
	_put()


func _put() -> void:
	var at := global_position
	var home := Vector4(at.x, at.y, at.z, global_basis.x.length())
	var color := tint.srgb_to_linear()
	for part in _layers:
		part.set_instance_shader_parameter("age", _age)
		part.set_instance_shader_parameter("until", _until)
		part.set_instance_shader_parameter("home", home)
		part.set_instance_shader_parameter("tint", Vector4(color.r, color.g, color.b, tint.a))


static func _high(v: Variant) -> float:
	return v[1] if v is Array else v


static func _any(dice: RandomNumberGenerator, v: Variant) -> float:
	return dice.randf_range(v[0], v[1]) if v is Array else float(v)


# The particles of a layer. The same every time, so that what was approved is what is seen.
static func _mesh(name_: String, order: int, layer: Dictionary) -> MultiMesh:
	var key := "%s/%d" % [name_, order]
	if _meshes.has(key):
		return _meshes[key]
	if _square == null:
		_square = QuadMesh.new()
		_square.size = Vector2(2, 2)
	var made := MultiMesh.new()
	made.transform_format = MultiMesh.TRANSFORM_3D
	made.use_colors = true
	made.use_custom_data = true
	made.mesh = _square
	var count: int = layer.get("n", 1)
	made.instance_count = count
	var dice := RandomNumberGenerator.new()
	dice.seed = hash(key)
	var arc: Array = layer.get("arc", [0.0, 360.0])
	for i in count:
		var share := (i + 0.5) / count if layer.get("even", true) else dice.randf()
		var a := deg_to_rad(lerpf(arc[0], arc[1], share) + _any(dice, layer.get("stray", 0.0)))
		var out := Vector3(sin(a), 0, -cos(a))          # 0 degrees is ahead
		var side := Vector3(cos(a), 0, sin(a))
		var at: Vector3 = layer.get("at", Vector3.ZERO) + out * _any(dice, layer.get("r", 0.0)) + Vector3.UP * _any(dice, layer.get("y", 0.0))
		var speed: Vector3 = out * _any(dice, layer.get("out", 0.0)) + side * _any(dice, layer.get("round", 0.0)) + Vector3.UP * _any(dice, layer.get("up", 0.0)) + Vector3.FORWARD * _any(dice, layer.get("ahead", 0.0))
		var pull: Vector3 = layer.get("pull", Vector3.ZERO)
		var delay: float = _any(dice, layer.get("delay", 0.0)) + float(layer.get("step", 0.0)) * i
		var life := _any(dice, layer.get("life", 0.8))
		made.set_instance_transform(i, Transform3D(Basis(speed, pull, Vector3.ZERO), at))
		made.set_instance_custom_data(i, Color(_any(dice, layer.get("size", 0.2)), delay, life, dice.randf()))
		made.set_instance_color(i, Color(deg_to_rad(_any(dice, layer.get("turn", 0.0))), deg_to_rad(_any(dice, layer.get("spin", 0.0))), dice.randf(), 1))
	_meshes[key] = made
	return made


static func _paint(name_: String, order: int, layer: Dictionary, endless_: bool) -> ShaderMaterial:
	var key := "%s/%d" % [name_, order]
	if _paints.has(key):
		return _paints[key]
	var made := ShaderMaterial.new()
	made.shader = load("res://addons/toon_fx/toon_fx.gdshader")
	made.render_priority = order
	var tones: Array = layer.tones
	made.set_shader_parameter("light_tone", tones[0])
	made.set_shader_parameter("mid_tone", tones[1])
	made.set_shader_parameter("dark_tone", tones[2])
	made.set_shader_parameter("shape", layer.shape)
	made.set_shader_parameter("endless", endless_)
	for name2: String in ["facing", "ending", "varied", "energy", "drag", "orbit", "wobble", "stretch", "swell", "pop", "form", "lands"]:
		if layer.has(name2):
			made.set_shader_parameter(name2, layer[name2])
	if layer.has("near"):
		made.set_shader_parameter("pull", layer.near)
	made.set_shader_parameter("place_light", Vector3(place_light.r, place_light.g, place_light.b))
	_paints[key] = made
	return made
