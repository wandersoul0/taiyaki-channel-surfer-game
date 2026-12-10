extends Control
@onready var Character = get_node("/root/MainGame/Character")
@onready var Camera = get_node("/root/MainGame/TVs and UI/MainCam")
@onready var Start_Screen = get_node("/root/MainGame/TVs and UI/Start_Screen")
@onready var lever = get_node("/root/MainGame/Lever")
@onready var main_text = $Label 
@onready var Game_Timer = $"../Timer"
signal interact

func _ready() -> void:
	Start_Screen.start_tutorial.connect(tutorial_start)
	hide()
func tutorial_start():
	Camera.new_tv()
	await get_tree().process_frame
	await Camera.cam_ready
	Character.enabled = true
	Start_Screen.hide()
	show()
	start()

func start():
	global.game_time = 30
	Character.enabled = false
	main_text.text = "Welcome to CHANNEL SURFER."
	await interact
	Character.enabled = true
	main_text.text = "You can move using Arrow Keys or WASD."
	await interact
	main_text.text = ("Go to the top of the Room. See that Lever? Click E to flip it.")
	await lever.lever_flipped
	global.game_time = 36
	main_text.text = ("Every time you flip a lever, you complete the room, and 6 seconds are added to the game timer.")
	await interact
	main_text.text = ("Beat as many rooms as possible before the timer runs out.")
	await interact
	main_text.text = ("Now go through the vent on the bottom right to proceed to the next room. Good Luck!")
	await Camera.cam_ready
	Start_Screen.game_start.emit()
	hide()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Interact"):
		interact.emit()
	
