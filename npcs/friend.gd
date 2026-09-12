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
	
	for line in lines:
		if not talking:
			return
		label.text = line
		animation_player.play("show")
		await get_tree().create_timer(2.5).timeout
		if not talking:
			return
		animation_player.play_backwards("show")
		await animation_player.animation_finished
	
	label.text = ""
	
	
func _on_body_exited(_body: Node2D) -> void:
	talking = false
	await get_tree().create_timer(1).timeout
	
	if !animation_player.is_playing():
		animation_player.play_backwards("show")

func update_dialog(val: String) -> void:
	label.text = val
