class_name Friend extends Area2D

@export var text : String = ""

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: RichTextLabel = $RichTextLabel

func _ready() -> void:
	label.text = text

func _on_body_entered(_body: Node2D) -> void:
	animation_player.play("show")

func _on_body_exited(_body: Node2D) -> void:
	await get_tree().create_timer(1).timeout
	
	if !animation_player.is_playing():
		animation_player.play_backwards("show")
