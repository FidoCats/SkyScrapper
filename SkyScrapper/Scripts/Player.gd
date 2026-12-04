extends CharacterBody2D
class_name Player



signal Died

@export_category("Properties")
@export var Speed: float = 200.0
@export var JumpVelocity: float = 250.0
@export var DashVelocity: float = 550.0
@export var GlideTime: float = 1.0
@export var DashCD: float = 0.5
@export var RespawnPos: Vector2 = Vector2(500,500)
@export_category("Nodes")
@export var DashTimer: Timer
@export var GlideTimer: Timer
@export var UnderRay: RayCast2D
@export var Sprite: AnimatedSprite2D
@export var ScreenNotifier: VisibleOnScreenNotifier2D
@export var Camera: Camera2D

var Direction: float = 1

var CanMove: bool = true
var CanDash: bool = true
var CanGlide: bool = true

var GlideLeft = 1.0

var Gravity: Vector2
var DesiredGravity: Vector2

var IsDead: bool = false
var IsJumping: bool = false



func _ready() -> void:
	Gravity = Vector2(0.0, 9.0)#9.8) #get_gravity()
	DesiredGravity = Gravity
	
	UpdateTimers()



func _physics_process(_delta: float) -> void:
	if CanMove:
		Movement(_delta)
	
	if not is_on_floor():
		velocity.y += DesiredGravity.y
		#print("GRAVITY: ", velocity.y)
	
	if is_on_floor() and GlideTimer.time_left != GlideTime:
		GlideReset()
	
	if Camera:
		MoveCamera()
	
	## Input
	if CanMove:
		if Input.is_action_just_pressed("space") and UnderRay.get_collider() != null or Input.is_action_just_pressed("space") and is_on_floor():
			Jump()
			#print("JUMP PRESSED")
		if Input.is_action_pressed("dash") and CanDash:
			Dash()
		if Input.is_action_pressed("space") and UnderRay.get_collider() == null:
			if CanGlide:
				Glide()
			else:
				DesiredGravity = Gravity
				GlideTimer.stop()
		if Input.is_action_just_released("space") and not IsJumping:
			DesiredGravity = Gravity
	
	move_and_slide()



func Movement(_delta: float):
	var InputDirection: float = Input.get_axis("left","right")
	
	if InputDirection != 0.0:
		Direction = InputDirection
		velocity.x = Direction * Speed
		#Sprite.flip_h = Direction
	else:
		velocity.x = lerp(velocity.x, 0.0, _delta * 5.5 * (Speed / 100)) #move_toward(velocity.x,0.0, _delta)
	
	if velocity.x != 0.0 and not Sprite.is_playing():
		Sprite.animation = "Walk"
		Sprite.play()
	
	if velocity.x > 0:
		UnderRay.target_position.x = -40
		Sprite.flip_h = true
	elif velocity.x < 0:
		UnderRay.target_position.x = 40
		Sprite.flip_h = false
	
	#print(InputDirection)
	
	move_and_slide()



func Jump():
	IsJumping = true
	velocity.y = -JumpVelocity
	#print(JumpVelocity)
	move_and_slide()
	#print(velocity.y)
	await get_tree().create_timer(0.25).timeout
	IsJumping = false



func Dash():
	if CanDash:
		CanDash = false
		velocity.x += velocity.x + DashVelocity * Direction
		move_and_slide()
		DashTimer.start()
		await DashTimer.timeout
		CanDash = true
		print("CAN NOW DASH")



func Glide():
	if CanGlide and not IsJumping:
		if GlideTimer.is_stopped():
			GlideTimer.start(GlideLeft)
		DesiredGravity = Gravity / 5.5
		if GlideTimer.time_left > 0.05:
			GlideLeft = GlideTimer.time_left
		if GlideTimer.time_left < 0.05:
			CanGlide = false
		print("GLIDE GLIDE GLIDE")
	else:
		DesiredGravity = Gravity
		GlideTimer.stop()
		print("Nevermore!")
	print("Glide Left: ", GlideLeft)



func MoveCamera():
	Camera.position.x = lerp(Camera.position.x, (150 * Direction), 1.85 * get_process_delta_time())



func  UpdateTimers():
	DashTimer.wait_time = DashCD
	GlideTimer.wait_time = GlideTime



func GlideReset():
	CanGlide = true
	GlideLeft = GlideTime



func Death():
	IsDead = true
	CanMove = false
	Sprite.animation = "Death"
	Sprite.play()
	print("Dead.")
	#while not Input.is_action_pressed("space") and IsDead:
		#if Input.is_action_just_pressed("space"):
			#print("No longer dead!")
			#Respawn()
			#break
	await get_tree().create_timer(1).timeout
	Respawn()



func Respawn():
	IsDead = false
	CanMove = true
	global_position = RespawnPos
	Direction = 1
	DesiredGravity = Gravity
	Sprite.animation = "Idle"
	Sprite.play()
	Died.emit()
	print("Respawned")
