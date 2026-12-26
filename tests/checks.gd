class_name Checks
extends SceneTree
## What the checks have in common: counting what is right and ending with the number of mistakes.

var failed := 0
var passed := 0


func _init() -> void:
	_go.call_deferred()


func _go() -> void:
	@warning_ignore("redundant_await")
	await run()
	print("%s %s: %d right, %d wrong" % [get_script().resource_path.get_file().get_basename().to_upper(), "PASS" if failed == 0 else "FAIL", passed, failed])
	quit(mini(failed, 100))


func run() -> void:
	pass


func good(what: String, is_good: bool, more: Variant = "") -> void:
	if is_good:
		passed += 1
	else:
		failed += 1
		print("FAIL ", what, " ", more)


func same(what: String, is_: Variant, wanted: Variant) -> void:
	good(what, is_ == wanted, "is %s, wanted %s" % [is_, wanted])
