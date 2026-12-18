class_name collectablecomponent
extends Area2D

@export var collectable_name: String
# Called when the node enters the scene tree for the first time.
func _on_body_entered(body: Node2D)-> void:
	if body is CharacterBody2D:
		print("COLLECTED:",collectable_name)
		GameManager.add_gift()
		get_parent().queue_free()
	
