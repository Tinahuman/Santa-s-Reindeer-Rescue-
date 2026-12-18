extends VideoStreamPlayer

func _ready() -> void:
	visible = false
	GameManager.game_won.connect(_play_ending)

func _play_ending() -> void:
	visible = true
	play()
