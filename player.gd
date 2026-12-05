extends CharacterBody2D

var perivousVelosity
const SPEED = 1000.0
const JUMP_VELOCITY = -1200.0
const DIVE_SPEED = 2200.0
const LOOK_SPEED = 10000
var currentDiveSpeed = DIVE_SPEED
var currentJumpVelosity = JUMP_VELOCITY
var currentJumpSpeed = JUMP_VELOCITY
var timeSinceGroundHit = 0
var currentSpeed = SPEED
var dived = false
var dead = false
var bobSpriteAir = load("res://CircleManAir.png")
var bobSpriteAirMoving = load("res://CircleManAirRight.png")
var bobGrounded = load("res://CircleMaGroundedn.png")
var goingDown
var gameReady
var hitGroundNormalSfx : AudioStream = load("res://Hit7 (1).wav")
var slamSfx : AudioStream = load("res://Hit7.wav")
var slamedSfx : AudioStream = load("res://Jump15.wav")
var headHit : AudioStream = load("res://Boom46.wav")
var deadSfx : AudioStream = load("res://Boom50.wav")
var deathSprite = load("res://CirclePersonDead.png")
var currentUpDirectionTarget
var gravityFlipped = false
var gravity = 980
var gravitySwapTimer : Timer

@export var cameraLooksStength = 10
@export var UI : CanvasLayer
@export var deathPos : Marker2D
@export var respawnOn = false
@export var respawnPoint : Marker2D
var intractedObjects = []

signal playerRespawned
func _physics_process(delta: float) -> void:
	
	#up_direction.y = lerp(up_direction.y,currentUpDirectionTarget.y, remap(gravitySwapTimer.time_left, gravitySwapTimer.wait_time, 0, 0, 1))
	goingDown = velocity.y < 0
	if(goingDown):
		$Sprite.flip_v = false
	else:
		$Sprite.flip_v = true
	# Add the gravity.
	if(dead):
		return

		
	timeSinceGroundHit += delta
	if not is_on_floor():
		velocity += (playerGravity() * timeSinceGroundHit) * delta
		timeSinceGroundHit += delta
		$Sprite.texture = bobSpriteAir
	
	if is_on_ceiling():
		velocity.y = -perivousVelosity.y
		$Auido.stream = headHit
		$Auido.play()
		print("Head Hit")
	# Handle jump.
	if is_on_floor():
		
		$Sprite.flip_v = false
		$Sprite.texture = bobGrounded
		
		
		var appliedJumpForce = 0
		if(dived):
			appliedJumpForce = JUMP_VELOCITY * 1.4
			$Auido.stream = slamSfx
			$Auido.play()
			print("SLAM", get_floor_normal(), velocity)
		else:
			appliedJumpForce = JUMP_VELOCITY
			$Auido.stream = hitGroundNormalSfx
			$Auido.play()
			print("HIT", get_floor_normal(), velocity)
			
		velocity.y = appliedJumpForce * (get_floor_normal().y * -1)
		dived = false
		currentJumpSpeed = JUMP_VELOCITY
		timeSinceGroundHit = 0
		
		
	if(Input.is_action_just_pressed("dive") && not is_on_floor() && not dived):
		$Auido.stream = slamedSfx
		$Auido.play()
		velocity.y = currentDiveSpeed * -up_direction.y
		dived = true
		#currentJumpSpeed = currentJumpVelosity * 1.4

			
			
			
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		$Sprite.rotation = move_toward(0, 0.2 * direction, SPEED)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		$Sprite.rotation = move_toward(rotation, 0, SPEED)
	
	perivousVelosity = velocity
	move_and_slide()
	var camDirection = Input.get_axis("lookUp", "lookDown")
	if camDirection:
		$Camera2D.offset.y = move_toward($Camera2D.offset.y, camDirection * 1000, delta * LOOK_SPEED)
	else:
		$Camera2D.offset.y = move_toward($Camera2D.offset.y, 0, delta * LOOK_SPEED)
		pass
		#$Camera2D.offset.y = lerp($Camera2D.offset.y, get_real_velocity().normalized().y * cameraLooksStength, delta)
	if(position.y > deathPos.position.y && !dead): 
		die()
func die():
	if(not dead):
		
		dead = true
		UI.deathScreenActive(true)
		$Auido.stream = deadSfx
		$Auido.play()
		$Sprite.texture = deathSprite
		$Sprite.z_index = 2
		#Temp Respawn Checkpoint Call
		#respawnCheckpoint()
func _ready() -> void:
	if(respawnOn):
		position = respawnPoint.position
	#gravity = get_gravity()
	gravitySwapTimer = $GravitySwapTimer
	#currentUpDirectionTarget = up_direction
	UI.connect("restartCheckpoint", respawnCheckpoint)
func win(endOfDemo):
	dead = true
	UI.winScreen(endOfDemo)
func resetVelocity():
	velocity = Vector2(velocity.x,0)
func flipGravity():
	gravityFlipped = !gravityFlipped
	
	# Set the default gravity direction to `Vector2(0, 1)`.
	#currentJumpVelosity = -currentJumpVelosity
	#currentDiveSpeed = -currentDiveSpeed
	
	gravitySwapTimer.start()
	up_direction.y = -up_direction.y
	velocity = Vector2(velocity.x,velocity.y/1.5)
func playerGravity() -> Vector2:
	return Vector2(0, gravity * -up_direction.y)
func addIntractable(node):
	intractedObjects.push_front(node)
func respawnCheckpoint():
	UI.deathScreenActive(false)
	position = get_parent().get_node("RespawnPoint").position
	if(gravityFlipped):
		flipGravity()
	velocity = Vector2(0,0)
	perivousVelosity = Vector2(0,0)
	dead = false
	
	for object in intractedObjects:
		if(object):
			
			object.reset()
	intractedObjects = []
	playerRespawned.emit()
func setCheckpoint(respawnPosition):
	respawnPoint.global_position = respawnPosition
	intractedObjects = []
