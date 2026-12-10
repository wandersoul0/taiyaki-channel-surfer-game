extends Label
@onready var timer: Timer = $Timer
@onready var start_screen = $"../Start_Screen"
@onready var label = $"."
@onready var pause_menu = get_node("/root/MainGame/TVs and UI/MainCam/cam/PauseMenu")
signal death

var game_active: bool = false

func add_time_bonus(add: float):
	if not timer.is_stopped():
		var new_time = timer.time_left + add
		timer.start(new_time)

func _ready() -> void:
	pause_menu.respawn.connect(respawn)
	await get_tree().process_frame
	global.game_time =30.0
	label.text = "%04.1f" % global.game_time
	
	await start_screen.game_start
	start_timer_ticking()

func start_timer_ticking():
	timer.start(global.game_time)
	game_active = true
	
func respawn():
	game_active = false
	global.dead = false
	global.room_score = 0
	global.game_time = 30.0
	await get_tree().create_timer(0.25).timeout
	timer.start(30.0)
	game_active = true

func _process(delta: float) -> void:
	if game_active == true:
		global.game_time = timer.time_left
		if not timer.is_stopped():
			label.text = "%04.1f" % timer.time_left
			
		if global.dead == false:
			if timer.time_left <= 0.0 or timer.is_stopped():
				label.text = "00.0"
				death.emit()
				global.dead = true
	else:
		label.text = "%04.1f" % float(global.game_time)
