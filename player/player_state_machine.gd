extends Node

@onready var player: Player = $".."

var current_state: PlayerState

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var states := get_children()
	for state in states:
		if state is PlayerState:
			state.prepare(player)
	var initial_state = states[0]
	current_state = initial_state


func _process(delta: float) -> void:
	_update_state(current_state.process(delta))

func _physics_process(delta: float) -> void:
	player.update_direction()
	_update_state(current_state.physics_process(delta))

func _update_state(new_state: PlayerState) -> void:
	if not new_state or new_state == current_state:
		return

	current_state.on_exit()
	current_state = new_state
	new_state.on_enter()
