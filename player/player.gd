class_name Player extends CharacterBody2D


const SPEED := 100.0
const JUMP_VELOCITY := -200.0

var current_animation := "idle"
var direction := 0.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D

func _physics_process(_delta: float) -> void:
	# Add the gravity.
	#if not is_on_floor():
	#	velocity += get_gravity() * delta

	# Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
	#	update_animation("jump")
	#	velocity.y = JUMP_VELOCITY

	move_and_slide()

func trying_to_jump() -> bool:
	return Input.is_action_just_pressed("ui_accept") and is_on_floor()

func update_direction() -> void:
	direction = Input.get_axis("ui_left", "ui_right")
	sprite.flip_h = direction == -1.0

func update_animation(name: String) -> bool:
	if name == current_animation:
		return false
	current_animation = name
	animation_player.play(name)
	return true
