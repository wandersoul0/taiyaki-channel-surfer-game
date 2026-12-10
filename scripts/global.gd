extends Node
var tv_num = 1
var go_room_load = false
var transitioning = false
@onready var Room1A = get_node("/root/MainGame/Rooms/Room1A")
@onready var Room2A = get_node("/root/MainGame/Rooms/Room2A")
@onready var Room3A = get_node("/root/MainGame/Rooms/Room3A")
@onready var Room4A = get_node("/root/MainGame/Rooms/Room4A")
@onready var Room5A = get_node("/root/MainGame/Rooms/Room5A")
@onready var Room1B = get_node("/root/MainGame/Rooms/Room1B")
@onready var Room2B = get_node("/root/MainGame/Rooms/Room2B")
@onready var Room3B = get_node("/root/MainGame/Rooms/Room3B")
@onready var Room4B = get_node("/root/MainGame/Rooms/Room4B")
@onready var Room5B = get_node("/root/MainGame/Rooms/Room5B")
@onready var lever = get_node("/root/MainGame/Lever")
const SLOT_1_ROOMS = ["1A", "2A", "3A", "4A", "5A"]
const SLOT_2_ROOMS = ["1B", "2B","3B", "4B", "5B"]
var active_room_1: Node = null
var active_room_2: Node = null
var lever_flipped
var room_score = 0
var personal_best = 0
var dead = false
var game_time
signal new_tv

func _ready():
	await get_tree().process_frame
	room_gen(1)
	room_gen(2)

func spawn_room(room, slot):
	var coords: Vector2
	if slot == 1:
		coords = Vector2(-500, 107)
	else:
		coords = Vector2(3829,106)
	if room == ("1A"):
		return Room1A.new_instance(coords,(0))
	elif room == ("2A"):
		return Room2A.new_instance(coords,(0))
	elif room == ("3A"):
		return Room3A.new_instance(coords,(0))
	elif room == ("4A"):
		return Room4A.new_instance(coords,(0))
	elif room == ("5A"):
		return Room5A.new_instance(coords,(0))
	elif room == ("1B"):
		return Room1B.new_instance(coords,(0))
	elif room == ("2B"):
		return Room2B.new_instance(coords,(0))
	elif room == ("3B"):
		return Room3B.new_instance(coords,(0))
	elif room == ("4B"):
		return Room4B.new_instance(coords,(0))
	elif room == ("5B"):
		return Room5B.new_instance(coords,(0))

func room_gen(slot: int):
	if slot == 1 and is_instance_valid(active_room_1):
		active_room_1.queue_free()
		active_room_1 = null
	elif slot == 2 and is_instance_valid(active_room_2):
		active_room_2.queue_free()
		active_room_2 = null
	var random_room_name: String
	if slot == 1:
		random_room_name = SLOT_1_ROOMS.pick_random()
	else:
		random_room_name = SLOT_2_ROOMS.pick_random()
	var spawned_node = spawn_room(random_room_name, slot)
	if slot == 1:
		active_room_1 = spawned_node
	else:
		active_room_2 = spawned_node
		
func change_room(room_number: int) -> void:
	if transitioning:
		return
	if room_number == tv_num:
		return
	transitioning = true
	tv_num = room_number
	new_tv.emit()

	var main_cam = get_node_or_null("/root/MainGame/MainCam")
	if main_cam:
		await main_cam.cam_ready
	if tv_num == 1:
		room_gen(2)
	else:
		room_gen(1)
	transitioning = false
