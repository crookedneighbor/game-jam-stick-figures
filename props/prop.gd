class_name Prop extends RigidBody2D

@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var sprite: Sprite2D = $Sprite2D

signal pickup_complete

func pick_up(new_parent: Node2D) -> void:
	self.reparent(new_parent)
	collision_shape.disabled = true
	gravity_scale = 0
	
	var above_player := Vector2(0, -1)
	var tween := create_tween()
	tween.tween_property(self, "position", above_player, 0.25)

	sprite.flip_v = true

	await tween.finished
	pickup_complete.emit(self)

func throw(direction: float) -> void:
	reparent(get_tree().root)
	sprite.flip_v = false

	collision_shape.disabled = false
	gravity_scale = 1
	
	var x_pos := global_position.x + 100
	# throw the other direction when facing that way
	if direction == -1: x_pos *= -1
	
	var target_position := Vector2(x_pos, global_position.y - 300)
	var impulse := target_position.normalized() * 200
	apply_central_impulse(impulse)

func bounce(direction: float) -> void:
	var target_position := Vector2(global_position.x + (direction * 10), global_position.y + 10)
	var impulse := target_position.normalized() * 200
	apply_central_impulse(impulse)
