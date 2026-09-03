class_name Prop extends RigidBody2D

@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var sprite: Sprite2D = $Sprite2D

func pick_up() -> void:
	collision_shape.disabled = true
	position.x = 0
	position.y = -1
	sprite.flip_v = true

func throw(direction: float) -> void:
	collision_shape.disabled = false
	reparent(get_tree().root)

	if direction == 1.0:
		print('right')
		return
	if direction == -1.0:
		print("left")
		return
	
	print('down')
		
