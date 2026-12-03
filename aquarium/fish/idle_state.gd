extends State

@export var speed = 50000
var direction : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	direction = -1
	get_parent().get_parent().get_node("Sprite2D").texture = load("res://assets/fish_idle.png")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	get_parent().get_parent().velocity = Vector2(speed*direction,0)*delta
	get_parent().get_parent().move_and_slide()

func _on_ray_cast_2d_near_wall() -> void:
	direction = -direction
	get_parent().get_parent().transform.x = Vector2(direction, 0.0)
