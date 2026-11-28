extends CanvasLayer

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var letter: Letter = $Letter

var play_button_visible: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	letter.grab_focus()
	
	await get_tree().create_timer(1).timeout
	if play_button_visible:
		return

	animation_player.play("appear")
	await animation_player.animation_finished
	play_button_visible = true

func play_game() -> void:
	get_tree().change_scene_to_file("res://level/rewind/game.tscn")
