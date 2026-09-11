class_name Friend extends Area2D

@export var text : String = ""

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: RichTextLabel = $RichTextLabel

func _ready() -> void:
	label.text = text

func _on_body_entered(body: Node2D) -> void:
	animation_player.play("show")


func _on_body_exited(body: Node2D) -> void:
	animation_player.play_backwards("show")
