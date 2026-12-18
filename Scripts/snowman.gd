extends CharacterBody2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	
	# Only trigger once all 9 gifts are collected!
	if GameManager.gifts_collected >= GameManager.total_gifts:
		GameManager.gifts_collected = 0
		GameManager.gifts_updated.emit(0)
		GameManager.has_reindeer = true
		
		visible = false # Snowman disappears!
		await get_tree().create_timer(0.8).timeout
		get_tree().change_scene_to_file("res://Scripts/santalobby.tscn") 
