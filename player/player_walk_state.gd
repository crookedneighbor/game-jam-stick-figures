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
		
	if Input.is_action_just_pressed("ui_accept") and player.is_on_floor():
		return jump_state

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if not direction:
		return idle_state
	
	player.sprite.flip_h = direction == -1.0
	player.velocity.x = direction * SPEED
	
	return null
