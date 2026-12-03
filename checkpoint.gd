extends Area2D
var checkpointUsed = false


func _on_body_entered(body: Node2D) -> void:
	if(checkpointUsed):
		return
	body.setCheckpoint($RespawnPoint.global_position)
	checkpointUsed = true
	playRespawnAnim()
	pass # Replace with function body.


func RecoveryDone() -> void:
	$Sprite.play("active")
	pass # Replace with function body.
func _ready() -> void:
	var player = get_tree().current_scene.find_child("Player") 
	if(player):
		print("Player Found")
		player.connect("playerRespawned", playRespawnAnim)
func playRespawnAnim():
	if(!checkpointUsed):
		return
	$RecovreryTimer.start()
	$Sprite.play("recovery")
