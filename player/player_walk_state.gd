class_name PlayerWalkState extends PlayerState

const ACCELERATION = 500.0

@onready var idle_state: PlayerIdleState = $"../PlayerIdleState"
@onready var jump_state: PlayerJumpState = $"../PlayerJumpState"

var since_last_step_sound: float = 0.0

func on_enter() -> void:
	player.update_animation("walk")
	player.play_sound("walk")
	
func on_exit() -> void:
	since_last_step_sound = 0.0

func process(_delta: float) -> PlayerState:
	since_last_step_sound += _delta
	if since_last_step_sound > .3:
		since_last_step_sound = 0
		player.play_sound("walk")
	return null

func physics_process(delta: float) -> PlayerState:
	if not player.is_on_floor():
		return idle_state
		
	if player.trying_to_jump():
		return jump_state

	if not player.direction:
		return idle_state
	

	player.velocity.x = move_toward(player.velocity.x, player.direction * player.get_speed(), ACCELERATION * delta)
	
	return null
