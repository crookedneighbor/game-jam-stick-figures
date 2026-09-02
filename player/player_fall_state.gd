class_name PlayerFallState extends PlayerState

const SPEED := 100
const JUMP_VELOCITY := -200.0

@onready var idle_state: PlayerIdleState = $"../PlayerIdleState"

func on_enter() -> void:
	player.update_animation("fall")
	
func on_exit() -> void:
	player.update_animation("RESET")

func process(_delta: float) -> PlayerState:
	return null

func physics_process(delta: float) -> PlayerState:
	if player.is_on_floor():
		return idle_state
		
	player.velocity += player.get_gravity() * delta

	var direction := player.get_direction()
	player.sprite.flip_h = direction == -1.0
	player.velocity.x = direction * SPEED
	return null
