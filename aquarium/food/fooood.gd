extends CharacterBody2D


const SPEED = 300.0

func _ready() -> void:
	if randi_range(0, 1) == 1:
		$Sprite2D.visible = true
		$Sprite2D2.visible = false
	else:
		$Sprite2D.visible = false
		$Sprite2D2.visible = true

func _physics_process(delta: float) -> void:
	velocity.y = SPEED
	
	move_and_slide()
