extends Area2D
var checkpointUsed = false


func _on_body_entered(body: Node2D) -> void:
	if(checkpointUsed):
		return
	body.setCheckpoint($RespawnPoint.global_position)
	$Sprite.modulate = Color(66.638, 98.086, 29.886, 1.0)
	pass # Replace with function body.
