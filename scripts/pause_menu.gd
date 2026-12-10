extends Control
@onready var Game_Timer = get_node("/root/MainGame/TVs and UI/Timer")
@onready var Start_Screen = get_node("/root/MainGame/TVs and UI/Start_Screen")
@onready var Camera = get_node("/root/MainGame/TVs and UI/MainCam")
@onready var death_screen = $"death Screen"
var paused = false
var is_dead = false
signal respawn

func _ready() -> void:
	Game_Timer.death.connect(on_death)
	
func on_death():
	is_dead = true
	death_screen.show()
	Engine.time_scale = 0
	show()

func _on_respawn_pressed() -> void:
	is_dead = false
	death_screen.hide()
	hide()
	Engine.time_scale = 1.0
	global.dead = false
	global.lever_flipped = false
	global.room_gen(1)
	respawn.emit()
	global.change_room(1)

func _process(delta: float) -> void:
	if is_dead:
		return
	if Input.is_action_just_pressed("Pause Game"):
		paused =! paused
	if paused==true:
		show()
		Engine.time_scale = 0
	else:
		hide()
		Engine.time_scale = 1
