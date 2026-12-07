class_name State
extends Node

@export var initial_state: State
@export var current_state: State

signal hunger(val)
signal die(val)
signal sleep(val)

func _ready() -> void:
	await get_tree().process_frame
	
	# Start in the initial state
	if initial_state:
		current_state = initial_state
		current_state.state()

# Called when entering this state
func enter(h: bool, d: bool, s: bool) -> void:
	if get_parent() is State:
		get_parent().hunger.emit(h)
		get_parent().die.emit(d)
		get_parent().sleep.emit(s)
	else:
		hunger.emit(h)
		die.emit(d)
		sleep.emit(s)

# Called when leaving this state
func exit(newState: State) -> void:
	current_state = newState
	newState.state()

func get_current_state():
	return current_state
