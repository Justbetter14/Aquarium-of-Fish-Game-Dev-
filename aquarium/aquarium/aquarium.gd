extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Button 1 --> Drop Food for fish (Left Click)
	# Buttons 2 --> Spawn New Fish (Right Click)
	# Button 3 --> Clean Dead Fish (Spacebar)
	
	if Input.is_action_just_pressed("Left Click"):
		# Spawn Food
		pass
	
	if Input.is_action_just_pressed("Right Click"):
		# Spawn Fish
		pass
	
	if Input.is_action_just_pressed("select"):
		Globals.clean.emit()
