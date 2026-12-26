extends Node3D
## Shows all effects one after another. Left and right choose, Space plays again.

var _stage := FxStage.new()
var _ids := ToonFxPack.names()
var _now := 64
var _fx: ToonFxPack
var _name := Label.new()
var _wait := 0.0


func _ready() -> void:
	add_child(_stage)
	var layer := CanvasLayer.new()
	add_child(layer)
	_name.position = Vector2(32, 24)
	_name.add_theme_font_size_override("font_size", 32)
	layer.add_child(_name)
	_start()


func _start() -> void:
	if is_instance_valid(_fx):
		_fx.queue_free()
	var id := _ids[_now]
	FxShow.set_up(_stage, id)
	_fx = ToonFxPack.new(id)
	add_child(_fx)
	_fx.basis = _stage.figure.basis
	_fx.play()
	_wait = 0.0
	_name.text = "%d  %s  (%s)" % [_now + 1, ToonFxPack.recipe_of(id).title, id]


func _process(dt: float) -> void:
	if not _fx.is_playing():
		_wait += dt
		if _wait > 0.5:
			_start()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_right"):
		_now = (_now + 1) % _ids.size()
		_start()
	elif event.is_action_pressed("ui_left"):
		_now = posmod(_now - 1, _ids.size())
		_start()
	elif event.is_action_pressed("ui_accept"):
		_start()
