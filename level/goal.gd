extends Area2D
@onready var task: Task = $Task

func _on_body_entered(body: Node2D) -> void:
	body.stop_timer()
	task.update_text("You are going to the party!\n\nYour final time is " + body.get_timer_time())
	task.visible = true
	get_tree().paused = true
