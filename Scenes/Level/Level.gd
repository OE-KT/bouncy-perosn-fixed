extends Node2D
@export var nextLevelUp : PackedScene
func reset():
	get_tree().reload_current_scene()
func nextLevel():
	get_tree().change_scene_to_node(nextLevelUp.instantiate())
func changeArea(objects : PackedScene):
	var scene = objects.instantiate()
	var oldObjects = find_child("Objects")
	call_deferred("add_child", scene)
	oldObjects.queue_free()
	$Player.resetVelocity()
	$Player.position = scene.startingPos.global_position
	$Player.respawnPoint.position = scene.startingPos.global_position
	$UiCanvas.transisionAninmation()
	
