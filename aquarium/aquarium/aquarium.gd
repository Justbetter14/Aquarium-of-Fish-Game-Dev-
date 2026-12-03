extends Node2D

const food := preload("res://food/fooood.tscn")
const fish := preload("res://fish/fish.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Button 1 --> Drop Food for fish (Left Click)
	# Buttons 2 --> Spawn New Fish (Right Click)
	# Button 3 --> Clean Dead Fish (Spacebar)
	
	if Input.is_action_just_pressed("Left Click"):
		var init := food.instantiate()
		init.global_position = get_global_mouse_position()
		add_child(init)
	
	if Input.is_action_just_pressed("Right Click"):
		var init := fish.instantiate()
		init.global_position = get_global_mouse_position()
		add_child(init)
	
	if Input.is_action_just_pressed("select"):
		Globals.clean.emit()
