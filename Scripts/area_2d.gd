extends Area2D

@export var dialouge_resourse: DialogueResource
@export var dialouge_start: String = "start"

func action()-> void:
	DialogueManager.show_example_dialogue_balloon(dialouge_resourse, dialouge_start)
