class_name Player extends CharacterBody2D

signal picked_up
signal threw

const MAX_HOLDING_SPEED := 50.0
const MAX_WALKING_SPEED := 80.0
const MAX_RUNNING_SPEED := 200.0

var current_animation := "idle"
var direction := 0.0
var last_direction := 0.0
var is_running := false

var max_memory := 600
var memory: Array[Dictionary] = []

var seconds_elapsed: int = 0

@onready var coyote_timer: Timer = $CoyoteTimer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D
@onready var up_prop_detector: RayCast2D = $UpPropDetector
@onready var down_prop_detector: RayCast2D = $DownPropDetector
@onready var directional_prop_detector: RayCast2D = $DirectionalPropDetector
@onready var grabber: Node2D = $Grabber
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var timer: Timer = $Timer
@onready var countup_timer: RichTextLabel = $Menu/CountupTimer
@onready var audio_player: AudioStreamPlayer2D = $AudioPlayer

const STEP = preload("uid://byqwnldwcsg3c")
const JUMP = preload("uid://dcvpx1qd2jjy6")
const PICKUP = preload("uid://c25uc87cpuxrg")
const THROW = preload("uid://dcuhaswfjinqg")

var current_collider: Prop = null
var holding: Prop = null
var rewinding := false

var prop_detectors: Array[RayCast2D] = []

func _ready() -> void:
	prop_detectors = [
		up_prop_detector,
		down_prop_detector,
		directional_prop_detector
	]
	GameManager.register_player(self)

func _process(_delta) -> void:
	if seconds_elapsed > 0:
		countup_timer.text = get_timer_time()

func get_timer_time() -> String:
	var minutes := floori(float(seconds_elapsed) / 60)
	var seconds := seconds_elapsed % 60
	return "%2d:%02d" % [minutes, seconds]

func _physics_process(_delta: float) -> void:
	if rewinding:
		var snapshot: Variant = get_snapshot()
		if not snapshot: 
			stop_rewind()
			return

		global_position = snapshot["position"]
		velocity = snapshot["velocity"]
		sprite.frame = snapshot["frame"]
		sprite.flip_h = snapshot["flip"]
		
		if not Input.is_action_pressed("rewind"):
			stop_rewind()
		return
	if Input.is_action_pressed("rewind"):
			start_rewind()
			return

	_update_current_collider()
	
	if up_prop_detector.is_colliding():
		current_collider.bounce(last_direction * -1)
	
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
	
	if !rewinding:
		make_snapshot()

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
	play_sound("pickup")
	picked_up.emit(node)

func throw() -> void:
	if holding is not Prop: return
	
	holding.throw(last_direction)
	threw.emit(holding)
	holding = null
	play_sound("throw")
	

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

func make_snapshot() -> void:
	memory.append({
		"position": global_position,
		"velocity": velocity,
		"frame": sprite.frame,
		"flip": sprite.flip_h
	})
	if memory.size() > max_memory:
		memory.pop_front()

func get_snapshot() -> Variant:
	if memory.size() == 0: return null
	return memory.pop_back()

func stop_rewind() -> void:
	rewinding = false
	collision_shape.disabled = false

func start_rewind() -> void:
	rewinding = true
	collision_shape.disabled = true

func _on_timeout() -> void:
	seconds_elapsed += 1

func start_timer() -> void:
	timer.start()

func stop_timer() -> void:
	timer.stop()

func play_sound(sound: String) -> void:
	if sound == "jump":
		audio_player.stream = JUMP
	elif sound == "walk":
		audio_player.stream = STEP
	elif sound == "pickup":
		audio_player.stream = PICKUP
	elif sound == "throw":
		audio_player.stream = THROW
	else:
		return
		
	audio_player.pitch_scale = randf_range(0.9, 1.1)
	audio_player.play()
