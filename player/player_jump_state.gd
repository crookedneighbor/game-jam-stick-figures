class_name PlayerJumpState extends PlayerState

const ACCELERATION := 400.00
const JUMP_VELOCITY := -200.0

@onready var idle_state: PlayerIdleState = $"../PlayerIdleState"
@onready var fall_state: PlayerFallState = $"../PlayerFallState"


func on_enter() -> void:
	player.update_animation("jump")
	player.play_sound("jump")
	
func on_exit() -> void:
	pass

func process(_delta: float) -> PlayerState:
	return null

func physics_process(delta: float) -> PlayerState:
	player.velocity.x = move_toward(player.velocity.x, player.direction * player.get_speed(), ACCELERATION * delta)
	var jump_power := JUMP_VELOCITY
	if player.holding:
		jump_power *= 0.75
	player.velocity.y = jump_power
		
	return fall_state
