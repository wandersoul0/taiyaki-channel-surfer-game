extends Label
@onready var label: Label = $"."

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	label.text = "Room Score: " + str(global.room_score)
