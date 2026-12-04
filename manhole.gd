extends Area2D

@export var targetHole : Node2D
var enabled = true
var targetPos : Marker2D

var justOpenedAnimation = false
func _ready() -> void:
	targetPos = $TelportPos
	
func _on_body_entered(body: Node2D) -> void:

	if(!enabled):
		return
	body.global_position = targetHole.getTelportPos()
	body.flipGravity()
	disableManhole()
	targetHole.disableManhole()
	
	pass # Replace with function body.
func getTelportPos() -> Vector2:
	return targetPos.global_position


func _on_manhole_renable_timeout() -> void:
	$Sprite.play("closing", -1, true)
	$Back.play("closing", -1, true)
	justOpenedAnimation = true
	enabled = true
	$BaseCollision/CollisionTop.set_deferred("disabled", true)
	pass # Replace with function body.
func disableManhole():
	$Sprite.play("closing")
	$Back.play("closing")
	enabled = false
	
	$BaseCollision/CollisionTop.set_deferred("disabled", false)
	$ManholeRenable.start()


func _on_back_animation_finished() -> void:
	if($Back.animation == "closing" and enabled):
		$Sprite.play("default", 1, false)
		$Back.play("default", 1, false)
		#justOpenedAnimation = false
		pass
	pass # Replace with function body.
