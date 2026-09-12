@tool
class_name Task extends CanvasLayer

signal task_acknowledged

@export var title_text: String = "":
	set(new_value):
		title.text = new_value
		title_text = new_value
@export var task_text: String = "":
	set(new_value):
		text.text = new_value
		task_text = new_value

@onready var title: RichTextLabel = $Title
@onready var text: RichTextLabel = $Text

func _ready() -> void:
	title.text = title_text
	text.text = task_text

func _on_letter_pressed() -> void:
	task_acknowledged.emit()
