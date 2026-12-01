@tool
extends Node2D
@export var dist : float

func _process(delta: float) -> void:
	
	if(Engine.is_editor_hint()):
		$Manhole.position.x = $Manhole2.position.x
		if($Manhole.position.y < $Manhole2.position.y):
			$Manhole.rotation_degrees = 0
			$Manhole2.rotation_degrees = 180
		else:
			$Manhole.rotation_degrees = 180
			$Manhole2.rotation_degrees = 0
