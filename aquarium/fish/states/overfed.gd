extends State

class_name Overfed

const h: bool = true
const d: bool = false
const s: bool = false

func state() -> void:
	super.enter(h, d, s)
	
	var sprite = get_parent().get_parent().get_node("Sprite2D")
	sprite.texture = load("res://assets/fish_overfed.png")

func foodEaten():
	if randi_range(0, 1) == 0:
		super.exit(get_parent().get_node("Dead"))
	else:
		super.exit(get_parent().get_node("Sleepy"))
		get_parent().get_parent().goldfish = 0
