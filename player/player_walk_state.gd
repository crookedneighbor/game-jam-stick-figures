class_name PlayerWalkState extends PlayerState

const ACCELERATION = 500.0

@onready var idle_state: PlayerIdleState = $"../PlayerIdleState"
@onready var jump_state: PlayerJumpState = $"../PlayerJumpState"

func on_enter() -> void:
	player.update_animation("walk")
	
func on_exit() -> void:
	pass

func process(_delta: float) -> PlayerState:
	return null

func physics_process(_delta: float) -> PlayerState:
	if not player.is_on_floor():
		return idle_state
		
	if player.trying_to_jump():
		return jump_state

	if not player.direction:
		return idle_state
	

	player.velocity.x = move_toward(player.velocity.x, player.direction * player.get_speed(), ACCELERATION * _delta)
	
	return null
