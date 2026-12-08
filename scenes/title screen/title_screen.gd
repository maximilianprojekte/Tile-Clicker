extends Control

#node paths
@onready var button: Button = $Button


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	#this line changes the scene from title screen to main scene 
	get_tree().change_scene_to_file("res://scenes/main scene/main_scene.tscn")
