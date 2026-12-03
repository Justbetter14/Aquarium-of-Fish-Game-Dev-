extends State


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	

func enter():
	super.enter()
	var sprite = get_parent().get_parent().get_node("Sprite2D")
	sprite.texture = load("res://assets/fish_overfed.png")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
