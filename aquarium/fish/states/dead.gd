extends State

class_name Dead

const h: bool = false
const d: bool = true
const s: bool = false

func state() -> void:
	super.enter(h, d, s)
	
	var sprite = get_parent().get_parent().get_node("Sprite2D")
	sprite.texture = load("res://assets/fish_dead.png")
