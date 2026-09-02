class_name PlayerJumpState extends PlayerState

const ACCELERATION := 400.00
const JUMP_VELOCITY := -200.0

@onready var idle_state: PlayerIdleState = $"../PlayerIdleState"
@onready var fall_state: PlayerFallState = $"../PlayerFallState"


func on_enter() -> void:
	player.update_animation("jump")
	
func on_exit() -> void:
	pass

func process(_delta: float) -> PlayerState:
	return null

func physics_process(delta: float) -> PlayerState:
	player.velocity.x = move_toward(player.velocity.x, player.direction * player.MAX_RUNNING_SPEED, ACCELERATION * delta)
	player.velocity.y = JUMP_VELOCITY
		
	return fall_state
