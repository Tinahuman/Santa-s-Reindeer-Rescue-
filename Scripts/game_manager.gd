extends Node

var gifts_collected: int = 0
var total_gifts: int = 9
var has_reindeer: bool = false

# Replace with your actual sound file path!
var pickup_sound: AudioStream = preload("res://lichess-beep.mp3")
var sfx_player: AudioStreamPlayer

signal gifts_updated(new_count: int)
signal timer_started
signal game_won

func _ready() -> void:
	sfx_player = AudioStreamPlayer.new()
	sfx_player.stream = pickup_sound
	add_child(sfx_player)

func add_gift() -> void:
	gifts_collected += 1
	gifts_updated.emit(gifts_collected)
	sfx_player.play()

func start_timer() -> void:
	timer_started.emit()

func finish_game() -> void:
	gifts_collected = 0
	gifts_updated.emit(0)
	has_reindeer = true
	game_won.emit()
