extends State

class_name Hangry

const h: bool = true
const d: bool = false
const s: bool = false

func state() -> void:
	super.enter(h, d, s)
	
	var sprite = get_parent().get_parent().get_node("Sprite2D")
	sprite.texture = load("res://assets/fish_hangry.png")
	
	$Timer.start()

func foodEaten():
	if randi_range(0, 1) == 0:
		if get_parent().get_parent().goldfish > 1:
			super.exit(get_parent().get_node("Overfed"))
			get_parent().get_parent().goldfish = 0
		else:
			super.exit(get_parent().get_node("Hangry"))
	else:
		super.exit(get_parent().get_node("Sleepy"))
		get_parent().get_parent().goldfish = 0

func _on_timer_timeout() -> void:
	if super.get_current_state() == get_parent().get_node("Hangry"):
		super.exit(get_parent().get_node("Dead"))
