extends Node

var mouse_position: Vector2:
	get:
		return get_viewport().get_mouse_position()
var close_presses := 0


func _ready() -> void:
	print("RUN_SCENE_TEST_OK")
	print("RUN_SCENE_USER_ARGS ", OS.get_cmdline_user_args())
	print("RUN_SCENE_DISPLAY ", DisplayServer.get_name())
	$ShownPanel/CloseButton.pressed.connect(func() -> void: close_presses += 1)
