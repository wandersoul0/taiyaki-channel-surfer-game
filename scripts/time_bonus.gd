extends Label
@onready var Player = get_node("/root/MainGame/Character")
@onready var bonus_flash = $"."
var active_tween: Tween 
func _ready():
	Player.time_bonus_added.connect(flash)
	modulate = Color(1,1,1,0)
func flash():
	if active_tween and active_tween.is_valid():
		active_tween.kill()
	active_tween = get_tree().create_tween()
	active_tween.tween_property(self, "modulate", Color.WHITE, 0.5)
	active_tween.tween_interval(2.0)
	active_tween.tween_property(self, "modulate", Color(1, 1, 1, 0), 0.5)
