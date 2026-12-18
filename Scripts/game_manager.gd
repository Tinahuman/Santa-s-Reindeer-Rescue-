extends Node


var gifts_collected: int = 0
var total_gifts: int = 9
var has_reindeer: bool = false

signal gifts_updated(new_count: int)

func add_gift() -> void:
	gifts_collected += 1
	gifts_updated.emit(gifts_collected)

signal timer_started

func start_timer()->void:
	timer_started.emit()
