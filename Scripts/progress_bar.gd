extends ProgressBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_value= GameManager.total_gifts
	value= GameManager.gifts_collected
	GameManager.gifts_updated.connect(_on_gifts_updated)


func _on_gifts_updated(new_count: int)-> void:
	value=new_count
