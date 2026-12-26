extends Checks
## The toon effects: that every recipe is spelled right, starts, ends and leaves nothing behind.
## godot_console --headless --fixed-fps 60 --path . --script res://tests/effects_test.gd

const EFFECT := ["title", "group", "layers", "endless"]
const LAYER := ["shape", "facing", "ending", "tones", "varied", "energy", "n", "arc", "even", "stray", "at", "r", "y", "out", "round", "up", "ahead", "pull", "drag", "orbit", "wobble", "lands", "size", "stretch", "swell", "pop", "form", "turn", "spin", "delay", "step", "life", "near"]
const MOST := 110              ## particles in one effect


func run() -> void:
	var titles := {}
	good("no name is there twice", ToonFxTownBook.ALL.keys().all(func(k: String) -> bool: return not ToonFxMoreBook.ALL.has(k)))
	for id: String in ToonFxPack.names():
		var recipe := ToonFxPack.recipe_of(id)
		good(id + " knows only known words", recipe.keys().all(func(k: String) -> bool: return k in EFFECT), recipe.keys())
		good(id + " has a group", recipe.group >= 0 and recipe.group < (ToonFxMoreBook if ToonFxMoreBook.ALL.has(id) else ToonFxTownBook).GROUPS.size())
		good(id + " has a title of its own", not titles.has(recipe.title))
		titles[recipe.title] = true
		var count := 0
		for layer: Dictionary in recipe.layers:
			for word: String in layer:
				good(id + " layer word", word in LAYER, word)
			good(id + " has a shape and three tones", layer.has("shape") and layer.tones.size() == 3)
			good(id + " never strobes", ToonFxPack._high(layer.get("life", 0.8)) >= 0.2)
			count += layer.get("n", 1)
		good(id + " is not too much", count <= MOST, count)
	same("every shape is drawn by the shader", _drawn(), ToonFxPack.Shape.size())
	await process_frame
	var before := root.get_child_count()
	var playing: Array[ToonFxPack] = []
	for id in ToonFxPack.names():
		playing.append(ToonFxPack.burst(root, id, Vector3(3, 0, 5), 1.5, 90.0))
	var longest := 0.0
	for fx in playing:
		good(fx.id + " plays", fx.is_playing() and fx.visible)
		good(fx.id + " has a sound length", fx.length > 0.1 and fx.length < 7.0, fx.length)
		if fx.endless:
			longest = maxf(longest, fx.length)
	good("ahead is where the heading points", (playing[0].global_basis * Vector3.FORWARD).normalized().is_equal_approx(Vector3.RIGHT))
	await _wait(4.5)
	for i in playing.size():
		var id := ToonFxPack.names()[i]
		if ToonFxPack.recipe_of(id).get("endless", false):
			good(id + " goes on", is_instance_valid(playing[i]) and playing[i].is_playing())
			if is_instance_valid(playing[i]):
				playing[i].stop()
		else:
			good(id + " is over and gone", not is_instance_valid(playing[i]))
	await _wait(longest + 0.2)
	same("nothing is left behind", root.get_child_count(), before)
	var again := ToonFxPack.new("friend")
	root.add_child(again)
	var ends := [0]
	again.ended.connect(func() -> void: ends[0] += 1)
	for i in 2:
		again.play()
		await _wait(again.length + 0.2)
	same("one that is kept can play again", [ends[0], again.is_playing(), again.visible], [2, false, false])
	var twin := ToonFxPack.new("friend")
	same("the same effect is made only once", again._layers[0].multimesh, twin._layers[0].multimesh)
	twin.free()
	again.free()


func _drawn() -> int:
	var code: String = load("res://addons/toon_fx/toon_fx.gdshader").code
	var count := 0
	while code.contains("(shape == %d)" % count):
		count += 1
	return count


func _wait(seconds: float) -> void:
	await create_timer(seconds).timeout
