class_name Player extends CharacterBody2D

const MAX_WALKING_SPEED := 130.0
const MAX_RUNNING_SPEED := 200.0

var current_animation := "idle"
var direction := 0.0
var is_running := false

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D

func _physics_process(_delta: float) -> void:
	is_running = Input.is_action_pressed("running")
	move_and_slide()

func trying_to_jump() -> bool:
	return Input.is_action_just_pressed("ui_accept") and is_on_floor()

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
