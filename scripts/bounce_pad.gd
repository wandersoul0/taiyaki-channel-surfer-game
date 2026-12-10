extends AnimatedSprite2D
@onready var area_one =$".."
@onready var area_two =$"../../../../Character/RoomTransitionDetection"
@onready var animated_sprite = $"."
signal bounce

var player_on_pad = false

func _process(_delta: float) -> void:
	var overlapping = area_one.overlaps_area(area_two)

	if overlapping and not player_on_pad:
		player_on_pad = true
		play("bounce")
		bounce.emit()

	elif not overlapping:
		player_on_pad = false
