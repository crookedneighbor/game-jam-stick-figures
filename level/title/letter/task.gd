@tool
class_name Task extends CanvasLayer

signal task_acknowledged

@export var title_text: String = "":
	set(new_value):
		if title:
			title.text = new_value
		title_text = new_value
@export var task_text: String = "":
	set(new_value):
		if text:
			text.text = new_value
		task_text = new_value

@onready var title: RichTextLabel = $Title
@onready var text: RichTextLabel = $Text
@onready var touch_screen_button: TouchScreenButton = $TouchScreenButton

func _ready() -> void:
	title.text = title_text
	text.text = task_text

func _on_letter_pressed() -> void:
	task_acknowledged.emit()

func update_text(val: String) -> void:
	task_text = val
