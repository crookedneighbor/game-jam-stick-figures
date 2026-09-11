class_name LockedDoor extends StaticBody2D

@export var door_name: String = "Door"

@onready var audio_player: AudioStreamPlayer2D = $AudioPlayer

const STILL_LOCKED = preload("uid://bswys7lw0ejq6")
const UNLOCK = preload("uid://b7c15msudkf1v")

func _on_body_entered(key: Node2D) -> void:
	# if it is player that has come in contact with the
	# door, instead set the key to the prop that the player is holding
	if key is Player:
		key = key.holding

	if key is not Key:
		return
	
	if key.door_name != door_name:
		audio_player.stream = STILL_LOCKED
		audio_player.play()
		return

	audio_player.stream = UNLOCK
	audio_player.play()
	var tween := create_tween()

	if key.consumable:
		key.queue_free()

	tween.tween_property(self, "modulate:a", 0, 1)
	await audio_player.finished
	queue_free()
