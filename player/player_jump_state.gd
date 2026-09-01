class_name PlayerJumpState extends PlayerState

const SPEED := 100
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
	var direction := Input.get_axis("ui_left", "ui_right")
	player.sprite.flip_h = direction == -1.0
	player.velocity.x = direction * SPEED
	player.velocity.y = JUMP_VELOCITY
		
	return fall_state
