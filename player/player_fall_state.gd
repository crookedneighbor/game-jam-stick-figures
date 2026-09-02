class_name PlayerFallState extends PlayerState

const ACCELERATION := 400.00

@onready var idle_state: PlayerIdleState = $"../PlayerIdleState"
@onready var jump_state: PlayerJumpState = $"../PlayerJumpState"

func on_enter() -> void:
	player.update_animation("jump")
	
func on_exit() -> void:
	player.update_animation("RESET")

func process(_delta: float) -> PlayerState:
	return null

func physics_process(delta: float) -> PlayerState:
	if player.is_on_floor():
		return idle_state

	if player.trying_to_jump():
		return jump_state

	player.velocity += player.get_gravity() * delta
	if player.velocity.y > 0:
		player.update_animation("fall")
	
	player.velocity.x = move_toward(player.velocity.x, player.direction * player.MAX_RUNNING_SPEED, ACCELERATION * delta)
	return null
