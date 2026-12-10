extends Label
@onready var label: Label = $"."

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	label.text = "Record: " + str(global.personal_best)
