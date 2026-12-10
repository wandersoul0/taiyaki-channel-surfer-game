extends AnimatedSprite2D
var enabled = true
var flipped = false
var cloned = false
@onready var area_one = $Area2D
@onready var area_two = $"../Character/RoomTransitionDetection"
@onready var animated_sprite = $"."
@onready var light = $PointLight2D
signal lever_flipped

func _ready() -> void:
	light.energy = 0
	frame = 0

func new_instance(target_pos: Vector2, target_rotation: float):
	var lever = duplicate()
	lever.cloned=true
	lever.position = target_pos
	get_parent().add_child(lever)
	
func kill_instance():
	if cloned==true:
		queue_free()

func _process(delta: float) -> void:
	if flipped != global.lever_flipped:
		flipped = global.lever_flipped
		if not flipped:
			light.energy = 0
			animated_sprite.play("Turn Off")
	if global.lever_flipped == false:
		flipped = false
	if global.lever_flipped == true:
		flipped = true
	if area_one.overlaps_area(area_two) and Input.is_action_just_pressed("Interact"):
		if not flipped:
			flipped = true
		else:
			return			
		global.lever_flipped = flipped
		if flipped==true:
			light.energy = 0
			animated_sprite.play("Turn On")
			await animated_sprite.animation_finished
			light.energy = 5
			global.lever_flipped = true
			lever_flipped.emit()
