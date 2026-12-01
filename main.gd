extends Node
var mainScene = load("res://Scenes/main.tscn")
func reset():
	
	
	get_tree().change_scene_to_packed(mainScene)
	
