class_name Friend extends Area2D

@export_multiline var text : String = ""

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: RichTextLabel = $RichTextLabel

var lines: PackedStringArray = []
var talking := false

func _ready() -> void:
	lines = text.split("\n")

func _on_body_entered(_body: Node2D) -> void:
	talking = true
	label.text = ""
	animation_player.play("show")
	
	for line in lines:
		label.text = line
		await get_tree().create_timer(1).timeout
	
	
func _on_body_exited(_body: Node2D) -> void:
	talking = false
	await get_tree().create_timer(2.5).timeout
	
	if !animation_player.is_playing():
		animation_player.play_backwards("show")

func update_dialog(val: PackedStringArray) -> void:
	lines = val
