extends Area2D

@export var targetHole : Node2D
var enabled = true
var targetPos : Marker2D
func _ready() -> void:
	targetPos = $TelportPos
	
func _on_body_entered(body: Node2D) -> void:

	
	body.position = targetHole.getTelportPos()
	body.flipGravity()
	#disableManhole()
	#targetHole.disableManhole()
	
	pass # Replace with function body.
func getTelportPos() -> Vector2:
	return targetPos.global_position


func _on_manhole_renable_timeout() -> void:
	enabled = true
	pass # Replace with function body.
func disableManhole():
	enabled = false
	$ManholeRenable.start()
