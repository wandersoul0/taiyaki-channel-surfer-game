extends Node2D
var cloned = false

func _ready() -> void:
	pass


func new_instance(target_pos: Vector2, target_rotation: float):
	var room = duplicate()
	room.position = target_pos
	room.cloned = true
	get_parent().add_child(room)
	return room
	
func kill_instance():
	if cloned==true:
		queue_free()

func _process(delta: float) -> void:
	pass
