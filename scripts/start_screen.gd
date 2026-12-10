extends Control
@onready var Character = get_node("/root/MainGame/Character")
@onready var Camera = get_node("/root/MainGame/TVs and UI/MainCam")
signal game_start
signal start_tutorial

func _ready() -> void:
	show()

func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	Camera.new_tv()
	await get_tree().process_frame
	await Camera.cam_ready
	Character.enabled = true
	game_start.emit()
	hide()

func _on_tutorial_pressed() -> void:
	start_tutorial.emit()
