extends Sprite2D
var spawned = true
var enabled = true
var tv_order = true
signal tv_order_true
signal tv_order_false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func new_instance(pos):
	var TV = duplicate()
	TV.enabled = true
	TV.position = pos
	get_parent().add_child(TV)
	if tv_order == true:
		TV.flip_h = false
	else: 
		TV.flip_h = true
	if TV.enabled:
		TV.activate()

func kill_TV_instance():
	spawned = false
	hide()
	tv_order =! tv_order
	
	if tv_order == true:
		new_instance(Vector2(-46,328))
		tv_order_true.emit()
	else: 
		new_instance(Vector2(3374,328))
		tv_order_false.emit()
	queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
