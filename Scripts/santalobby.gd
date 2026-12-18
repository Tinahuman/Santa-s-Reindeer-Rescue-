extends Node2D

@onready var sleigh: Node2D = $Sleigh
@onready var thank_you_label: Label = $CanvasLayer/ThankYouLabel

func _ready() -> void:
	if GameManager.has_reindeer:
		thank_you_label.visible = true
		await get_tree().create_timer(2.0).timeout
		
		# Smoothly fly Santa's sleigh up and off the top-right corner!
		var tween := create_tween()
		tween.tween_property(sleigh, "position", sleigh.position + Vector2(600, -400), 3.0)
