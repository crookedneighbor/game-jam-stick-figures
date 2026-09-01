@abstract
class_name PlayerState extends Node

var player: Player

func prepare(p: Player) -> void:
	player = p

@abstract func on_enter()
@abstract func on_exit()
@abstract func process(_delta: float) -> PlayerState
@abstract func physics_process(_delta: float) -> PlayerState
