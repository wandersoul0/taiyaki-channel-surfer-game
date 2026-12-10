extends CharacterBody2D

#If its working dont touch it.

@export var max_walk_speed:float = 300.0
@export var accel:float = 1500.0
@export var decel:float = 2000.0
@export var jump_vel = -470.0
@onready var pause_menu = get_node("/root/MainGame/TVs and UI//MainCam/cam/PauseMenu")
@onready var timer = get_node("/root/MainGame/TVs and UI/Timer")
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var PlayerRoomTransitionDetection = $RoomTransitionDetection
@onready var RoomTransition1 = $"../TV Arenas/TV1 Area/RoomTransit1"
@onready var RoomTransition2 = $"../TV Arenas/TV2 Area/RoomTransit2"
@onready var bounce_pad = $"../Rooms/Room1A/Bounce Pad"
@onready var lever = $"../Lever"
@onready var lever2 = $"../Lever2"
signal RoomTransit1
signal RoomTransit2
signal time_bonus_added
var enabled = false
var down_mult = 0.9
var grav_mult = 1
var dir

func _ready():
	pause_menu.respawn.connect(respawn)
	lever.lever_flipped.connect(lever_flipped)
	lever2.lever_flipped.connect(lever_flipped)
	global.new_tv.connect(new_tv)
	while not enabled:
		await get_tree().process_frame
	enabled = false
	global_position.x = 35.0
	velocity.x = -300.0
	await get_tree().create_timer(0.3).timeout
	enabled = true

func respawn():
	enabled = false
	velocity = Vector2.ZERO
	global_position.x = 35.0
	global_position.y = 483
	velocity.x = -300.0
	await get_tree().create_timer(0.25).timeout
	enabled = true
	
	

func new_tv():
	enabled = false
	velocity = Vector2.ZERO
	if global.tv_num == 1:
		global_position.x = 35.0
		await $"../TVs and UI/MainCam".cam_ready
		velocity.x = -300.0
	if global.tv_num == 2:
		global_position.x = 3280.0
		await $"../TVs and UI/MainCam".cam_ready
		velocity.x = 300.0
	await get_tree().create_timer(0.25).timeout
	enabled = true
	global.transitioning = false

func bounce():
	print("BOUNCE SIGNAL RECEIVED")
	velocity.y = jump_vel * 1.5
	
func lever_flipped():
	timer.add_time_bonus(6)
	time_bonus_added.emit()

func _physics_process(delta: float) -> void:
	if enabled == true:
		if not is_on_floor():
			velocity += get_gravity() * grav_mult * delta
			if velocity.y < 0 and not Input.is_action_pressed("Jump"):
				velocity.y += get_gravity().y * down_mult * delta

		if Input.is_action_pressed("Jump") and is_on_floor():
			velocity.y = jump_vel

		dir = Input.get_axis("Move Left", "Move Right")
		if dir:
			velocity.x = move_toward(velocity.x, dir * max_walk_speed, accel * delta)
		else:
			velocity.x = move_toward(velocity.x, 0, decel * delta)
			
	if PlayerRoomTransitionDetection.overlaps_area(RoomTransition1) and global.lever_flipped==true:
		global.change_room(2)
		global.room_score += 1
		global.lever_flipped = false
	if PlayerRoomTransitionDetection.overlaps_area(RoomTransition2) and global.lever_flipped==true:
		global.change_room(1)
		global.room_score += 1
		global.lever_flipped = false
	if global.room_score > global.personal_best:
		global.personal_best = global.room_score

	move_and_slide()
	
	if velocity.x > 0:
		animated_sprite.flip_h = false
	if velocity.x < 0:
		animated_sprite.flip_h = true
	if not is_on_floor():
		animated_sprite.play("Jump")
	elif dir != 0:
		animated_sprite.play("Walk")
	else:
		animated_sprite.play("Idle")
