extends Camera2D
signal cam_ready
var tween_speed = 2
var moving = false

func _ready() -> void:
	global.new_tv.connect(new_tv)

func new_tv():
	if moving:
		return
	moving = true
	var tween = get_tree().create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	if global.tv_num == 1:
		tween.tween_property(self, "position", Vector2(-46.0, 335), (tween_speed))
	elif global.tv_num == 2:
		tween.tween_property(self, "position", Vector2(3380, 335), (tween_speed))
	await tween.finished 
	moving = false
	cam_ready.emit()
func _process(delta: float) -> void:
	pass
