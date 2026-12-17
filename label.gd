extends Label

@export var countdown_timer: Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not countdown_timer:
		return
	var time_left: int= int(ceil(countdown_timer.time_left))
	text = "%ds" % time_left
