class_name PlayerWalkState extends PlayerState

const SPEED := 100.0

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

	var direction := player.get_direction()
	if not direction:
		return idle_state
	
	player.sprite.flip_h = direction == -1.0
	player.velocity.x = direction * SPEED
	
	return null
