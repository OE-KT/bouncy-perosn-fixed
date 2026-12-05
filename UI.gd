extends CanvasLayer
signal restartCheckpoint
signal showLevelTeransion
var tweener
var mainMenu = preload("res://Scenes/MainMenu.tscn")
func deathScreenActive(active):
	$UI/Death.visible = active
func winScreen(demoScreen):
	$UI/WinScreen.visible = true
	if(demoScreen):
		endOfDemo()
func endOfDemo():
	$UI/WinScreen/GameBy.visible = true
	$UI/WinScreen/HavenGameJam2.visible = true
	$UI/WinScreen/GameBy2.visible = true
	$UI/WinScreen/NextLevel.visible = false
func resetFromCheckpoint():
	restartCheckpoint.emit()
func resetGame():
	get_tree().current_scene.reset()
func _ready() -> void:
	get_node("UI/Death/Revive").connect("pressed", resetFromCheckpoint)
	get_node("UI/WinScreen/Replay").connect("pressed", resetGame)
	get_node("UI/WinScreen/NextLevel").connect("pressed", nextLevel)
	get_node("UI/WinScreen/MainMenu").connect("pressed", mainMenuGo)
func nextLevel():
	get_tree().current_scene.nextLevel()
func transisionAninmation():
	if(tweener):
		tweener.kill()
	tweener = get_tree().create_tween()
	tweener.tween_property($UI/ScreenTransision, "self_modulate", Color(0,0,0,255), 1)
	tweener.tween_property($UI/ScreenTransision, "self_modulate", Color(0,0,0,0), 0)
func loaddedTransision():
	pass
func mainMenuGo():
	get_tree().change_scene_to_node(mainMenu.instantiate())
