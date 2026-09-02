class_name Player extends CharacterBody2D

const MAX_WALKING_SPEED := 130.0
const MAX_RUNNING_SPEED := 200.0

var current_animation := "idle"
var direction := 0.0
var is_running := false

@onready var coyote_timer: Timer = $CoyoteTimer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D

func _physics_process(_delta: float) -> void:
	is_running = Input.is_action_pressed("running")

	var was_on_floor := is_on_floor()
	move_and_slide()

	# only start the timer if the player has _just_ fallen off a ledge
	if was_on_floor and not is_on_floor():
		coyote_timer.start()

func trying_to_jump() -> bool:
	return Input.is_action_just_pressed("ui_accept") and (is_on_floor() or coyote_timer.time_left > 0)

func get_speed() -> float:
	if is_running:
		return MAX_RUNNING_SPEED
	return MAX_WALKING_SPEED

func update_direction() -> void:
	direction = Input.get_axis("ui_left", "ui_right")
	sprite.flip_h = direction == -1.0

func update_animation(name: String) -> bool:
	if name == current_animation:
		return false
	current_animation = name
	animation_player.play(name)
	return true
