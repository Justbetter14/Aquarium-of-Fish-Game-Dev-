extends State

class_name Sleepy

const h: bool = false
const d: bool = false
const s: bool = true

func state() -> void:
	super.enter(h, d, s)
	
	var sprite = get_parent().get_parent().get_node("Sprite2D")
	sprite.texture = load("res://assets/fish_sleepy.png")
	
	$Timer.start()


func _on_timer_timeout() -> void:
	if randi_range(0, 1) == 0:
		super.exit(get_parent().get_node("Hangry"))
	else:
		super.exit(get_parent().get_node("Idle"))
