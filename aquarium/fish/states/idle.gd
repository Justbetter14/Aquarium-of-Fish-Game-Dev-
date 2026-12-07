extends State

class_name Idle

const h: bool = false
const d: bool = false
const s: bool = false

func state() -> void:
	super.enter(h, d, s)
	
	var sprite = get_parent().get_parent().get_node("Sprite2D")
	sprite.texture = load("res://assets/fish_idle.png")
	
	$Timer.start()


func _on_timer_timeout() -> void:
	super.exit(get_parent().get_node("Hangry"))
