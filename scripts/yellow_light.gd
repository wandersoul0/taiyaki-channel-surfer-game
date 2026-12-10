extends PointLight2D
#literally the only reason this script exists is because this light 
#has a massive hitbox that i kept clicking on by accident. 
#this script lets me hide them in the editor while they still 
#function perfectly in game. 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
