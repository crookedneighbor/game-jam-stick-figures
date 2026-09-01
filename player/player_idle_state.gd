class_name PlayerIdleState extends PlayerState

const SPEED := 10

@onready var walk_state: PlayerWalkState = $"../PlayerWalkState"
@onready var jump_state: PlayerJumpState = $"../PlayerJumpState"
@onready var fall_state: PlayerFallState = $"../PlayerFallState"

func on_enter() -> void:
	player.update_animation("idle")
	
func on_exit() -> void:
	pass

func process(_delta: float) -> PlayerState:
	return null

func physics_process(_delta: float) -> PlayerState:
	if not player.is_on_floor():
		return fall_state

	if Input.is_action_just_pressed("ui_accept") and player.is_on_floor():
		return jump_state

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		return walk_state
	
	player.velocity.x = move_toward(player.velocity.x, 0, SPEED)
	return null
