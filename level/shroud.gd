class_name Shroud extends Area2D

var collision_shape: CollisionShape2D
const fill_color := Color("#242e38")

var entering := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collision_shape = _get_first_shape()
	if !collision_shape:
		print("missing shape")
		return
		

func _get_first_shape() -> CollisionShape2D:
	for child in get_children():
		if child is CollisionShape2D:
			return child
	return null

func _draw() -> void:
	if collision_shape and collision_shape.shape:
		# Draw the Shape2D resource directly with a solid color
		collision_shape.shape.draw(get_canvas_item(), fill_color)
		pass

func _on_enter(_body: Node2D) -> void:
	if entering:
		return

	entering = true
	var tween := create_tween()
	
	tween.tween_property(self, "modulate:a", 0, 1).set_trans(Tween.TransitionType.TRANS_SINE)
	await tween.finished
	queue_free()
	
