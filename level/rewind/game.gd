extends Node2D

@onready var player: Player = $Player
@onready var friend: Friend = $"Task Section/Friend"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.picked_up.connect(_on_pickup)
	player.threw.connect(_on_threw)


func _on_pickup(_item: Prop) -> void:
	friend.update_dialog(["you got it!"])

func _on_threw(_item: Prop) -> void:
	friend.update_dialog(["you had it..."])
