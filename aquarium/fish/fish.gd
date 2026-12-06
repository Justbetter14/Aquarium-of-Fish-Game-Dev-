extends CharacterBody2D

@export var speed = 100
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite = $Sprite2D
var direction = -1

var hungry: bool = false
signal foodAte

var mouseInRange: bool = false
var dead: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.clean.connect(kill)

func _physics_process(delta: float) -> void:
	if hungry and get_tree().get_nodes_in_group("food"):
		$Mouth/CollisionShape2D.visible = true
		var closeFood := get_tree().get_first_node_in_group("food")
		var currDist := global_position.distance_to(closeFood.global_position)
		for food in get_tree().get_nodes_in_group("food"):
			var dist = global_position.distance_to(food.global_position)
			
			if dist < currDist:
				currDist = dist
				closeFood = food
		
		velocity = speed * (global_position.direction_to(closeFood.global_position))
		
		move_and_slide()
	
	else:
		$Mouth/CollisionShape2D.visible = false
		
		velocity.x = direction * speed
		
		move_and_slide()
		
		if $RayCast2D.is_colliding():
			direction *= -1
			sprite.flip_h = not sprite.flip_h
			$RayCast2D.scale.x *= -1
			$Mouth.scale.x *= -1

func kill():
	if mouseInRange and dead:
		queue_free()

func _on_mouse_entered() -> void:
	mouseInRange = true

func _on_mouse_exited() -> void:
	mouseInRange = false
