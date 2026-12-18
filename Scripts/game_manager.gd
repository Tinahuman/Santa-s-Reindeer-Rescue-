extends Node


var gifts_collected: int = 0
var total_gifts: int = 9
var has_reindeer: bool = false

signal gifts_updated(new_count: int)

func add_gift() -> void:
	gifts_collected += 1
	gifts_updated.emit(gifts_collected)

signal timer_started

func finish_game() -> void:
	gifts_collected = 0
	gifts_updated.emit(0)
	has_reindeer = true
	await get_tree().create_timer(0.8).timeout
	get_tree().change_scene_to_file("res://Scripts/santalobby.tscn")


func start_timer()->void:
	timer_started.emit()
