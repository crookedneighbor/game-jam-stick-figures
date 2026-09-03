class_name Player extends CharacterBody2D

const MAX_HOLDING_SPEED := 50.0
const MAX_WALKING_SPEED := 130.0
const MAX_RUNNING_SPEED := 200.0

var current_animation := "idle"
var direction := 0.0
var last_direction := 0.0
var is_running := false

@onready var coyote_timer: Timer = $CoyoteTimer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D
@onready var up_prop_detector: RayCast2D = $UpPropDetector
@onready var down_prop_detector: RayCast2D = $DownPropDetector
@onready var directional_prop_detector: RayCast2D = $DirectionalPropDetector
@onready var grabber: Node2D = $Grabber

var current_collider: Prop = null
var holding: Prop = null

var prop_detectors: Array[RayCast2D] = []

func _ready() -> void:
	prop_detectors = [
		up_prop_detector,
		down_prop_detector,
		directional_prop_detector
	]

func _physics_process(_delta: float) -> void:
	_update_current_collider()
	
	if Input.is_action_just_pressed("grab") and can_grab():
		grab(current_collider)
	elif Input.is_action_just_pressed("grab") and can_throw():
		throw()

	is_running = Input.is_action_pressed("running")

	var was_on_floor := is_on_floor()
	move_and_slide()

	# only start the timer if the player has _just_ fallen off a ledge
	if was_on_floor and not is_on_floor():
		coyote_timer.start()

func trying_to_jump() -> bool:
	return Input.is_action_just_pressed("jump") and (is_on_floor() or coyote_timer.time_left > 0)

func can_grab() -> bool:
	return current_collider and not holding

func can_throw() -> bool:
	return holding is Prop

func grab(node: Prop) -> void:
	node.pickup_complete.connect(_on_pickup_complete)
	node.pick_up(grabber)
	velocity = Vector2.ZERO

func throw() -> void:
	if holding is not Prop: return
	
	holding.throw(last_direction)
	holding = null

func get_speed() -> float:
	if holding: return MAX_HOLDING_SPEED
	if is_running: return MAX_RUNNING_SPEED
	return MAX_WALKING_SPEED

func update_direction() -> void:
	direction = Input.get_axis("left", "right")
	if direction:
		last_direction = direction
		directional_prop_detector.target_position.x = -5.0 if direction == -1.0 else 5.0
	sprite.flip_h = last_direction == -1.0

func update_animation(anim_name: String) -> bool:
	if anim_name == current_animation:
		return false
	current_animation = anim_name
	animation_player.play(anim_name)
	return true

func _update_current_collider() -> void:
	for detector in prop_detectors:
		if detector.is_colliding():
			current_collider = detector.get_collider()
			return

	current_collider = null

func _on_pickup_complete(node: Prop) -> void:
	holding = node
	holding.pickup_complete.disconnect(_on_pickup_complete)
