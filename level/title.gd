extends CanvasLayer

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var play_button_visible: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(1).timeout
	if play_button_visible:
		return

	animation_player.play("appear")
	await animation_player.animation_finished
	play_button_visible = true

func _unhandled_input(event: InputEvent) -> void:
	if event is not InputEvent:
		return
	if not event.pressed:
		return
	
	if play_button_visible:
		animation_player.play("disappear")
		await animation_player.animation_finished
		get_tree().change_scene_to_file("res://level/rewind/game.tscn")

	play_button_visible = true
	animation_player.play('show')
