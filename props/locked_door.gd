class_name LockedDoor extends StaticBody2D

@export var door_name: String = "Door"

func _on_body_entered(key: Node2D) -> void:
	# if it is player that has come in contact with the
	# door, instead set the key to the prop that the player is holding
	if key is Player:
		key = key.holding

	if key is not Key:
		return
	
	if key.door_name != door_name:
		print('boo sound effect')
		return

	print('yay sound effect')

	queue_free()
	if key.consumable:
		key.queue_free()
