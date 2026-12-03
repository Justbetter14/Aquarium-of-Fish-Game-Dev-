extends CharacterBody2D

@export var speed = 100
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite = $Sprite2D
var direction = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	velocity.x = direction * speed
	
	move_and_slide()
	
	if $Sprite2D/RayCast2D.is_colliding():
		direction *= -1
		sprite.flip_h = not sprite.flip_h
		$Sprite2D/RayCast2D.scale.x *= -1
