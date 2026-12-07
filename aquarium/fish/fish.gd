extends CharacterBody2D

@export var speed = 100
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite = $Sprite2D
var direction = -1

@export var hungry: bool = false
var foodAte: bool = false
var goldfish: int = 0

var mouseInRange: bool = false
@export var dead: bool = false

@export var sleep: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.clean.connect(kill)
	$StateMachine.hunger.connect(hungerSwap)
	$StateMachine.die.connect(dieSwap)
	$StateMachine.sleep.connect(sleepSwap)

func _physics_process(delta: float) -> void:
	if sleep:
		$Mouth/CollisionShape2D.disabled = true
	elif dead:
		$Mouth/CollisionShape2D.disabled = true
		if position.y > 20: position.y -= speed * delta
	elif hungry and get_tree().get_nodes_in_group("food"):
		if foodAte:
			$StateMachine/Hangry.foodEaten()
			$StateMachine/Overfed.foodEaten()
			
			foodAte = false
		else:
			$Mouth/CollisionShape2D.disabled = false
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
		$Mouth/CollisionShape2D.disabled = true
		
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

func hungerSwap(val):
	hungry = val
	
func dieSwap(val):
	dead = val

func sleepSwap(val):
	sleep = val
