@tool
class_name Letter extends Button

@export var title_text: String = "":
	set(value):
		if task: task.title_text = value
		title_text = value
@export_multiline var task_text: String = "":
	set(value):
		if task: task.task_text = value
		task_text = value

@onready var task: Task = $Task
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var state := "closed"

func _ready() -> void:
	task.title_text = title_text
	task.task_text = task_text

func _on_button_pressed() -> void:
	if state == "closing" or state == "opening":
		return

	if state == "closed":
		state = "opening"
		process_mode = Node.PROCESS_MODE_ALWAYS
		get_tree().paused = true
		animation_player.play("show_letter")
		await animation_player.animation_finished
		state = "open"
		return
	
	print('unknown state')

func _on_task_acknowledgement() -> void:
	if state == "open":
		state = "closing"
		animation_player.play_backwards("show_letter")
		get_tree().paused = false
		process_mode = Node.PROCESS_MODE_INHERIT
		get_tree().change_scene_to_file("res://level/rewind/game.tscn")
		return
