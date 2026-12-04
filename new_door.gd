@tool
extends StaticBody2D
@export var doorLength = 0

@export var moveAmmount = Vector2(0,0)
@export var button : Node2D
var doorOpen = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if(button):
		
		button.connect("body_entered", openDoor)
	
	$Collision.shape = $Collision.shape.duplicate()
	updateDoorVisuals()
	updateDoorCollision()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Engine.is_editor_hint()):
		updateDoorVisuals()
		
		pass
	pass
func updateDoorCollision():
	var middlePos = ($Bottom.position + $Top.position) / 2
	$Collision.position = middlePos
	$Collision.shape.size.y = doorLength
	
func updateDoorVisuals():
	$Top.position = $Bottom.position + Vector2(0, -doorLength)
	$Line2D.set_point_position(0, $Bottom.position)
	$Line2D.set_point_position(1, $Top.position)
	pass
func openDoor(body: Node2D) -> void:
	if(doorOpen):
		return
	if(button.requireSlam && not body.dived):
		return
	print("Door Open")
	$Collision.set_deferred("disabled", true)
	$Line2D.visible = false
	button.pushedButton()
	doorOpen = true
	body.addIntractable(self)
	pass # Replace with function body.
func reset():
	doorOpen = false
	$Collision.set_deferred("disabled", false)
	$Line2D.visible = true
	button.unpushButton()
	
