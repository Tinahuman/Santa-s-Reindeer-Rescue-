extends Timer

func _ready() -> void:

	
	# Connect GameManager's signal to this Timer's built-in start() function
	GameManager.timer_started.connect(start)
