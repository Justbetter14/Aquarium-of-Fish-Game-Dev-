extends Area2D


const SPEED = 300.0

func _ready() -> void:
	if randi_range(0, 1) == 1:
		$Sprite2D.visible = true
		$Sprite2D2.visible = false
	else:
		$Sprite2D.visible = false
		$Sprite2D2.visible = true

func _physics_process(delta: float) -> void:
	if position.y < 320: position.y += SPEED * delta


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("foodEatable"):
		area.get_parent().foodAte = true
		area.get_parent().goldfish += 1
		queue_free()
