extends Label

@export var countdown_timer: Timer

func _process(delta: float) -> void:
	if not countdown_timer or countdown_timer.is_stopped():
		visible= false
		return
		
	visible = true
	var time_left: int = int(ceil(countdown_timer.time_left))
	text = "Time left: %ds" % time_left
