extends CharacterBody2D

@export var Acceleration := 750
@export var Speed := 200
@export var CrouchSpeed := 100
@export var Friction := 500
@export var Gravity := 700
@export var FallGravity := 1650
@export var JumpStrength := 275
@export var FadeTime := 1
@export var ScreenShaking = false
@export var NewNoise: FastNoiseLite

@onready var Camera = $Camera
@onready var CoyoteTimer = $CoyoteTime
@onready var Sprite = $Sprite
@onready var Fade = $FadeRect
@onready var JumpBufferTimer = $JumpBufferTime
@onready var CollisionShape = $Collision
@onready var CrouchCollisionShape = $CrouchCollision

var TimePassed = 0
var Climbing = false
var Dead = false
var Crouching = false
var SpawnPoint = Vector2.ZERO
var CameraPos = Vector2.ZERO

func  _ready() -> void:
	CameraPos = Camera.position
	SpawnPoint = global_position
	Fade.color = Color()
	var FadeTweenIn = create_tween()
	FadeTweenIn.tween_property(Fade, "color", Color(0.0, 0.0, 0.0, 0.0), FadeTime*2)
	FadeTweenIn.play()

func JumpGravity():
	if velocity.y < 0:
		return Gravity
	return FallGravity
	
func _physics_process(delta: float) -> void:
	var InputDirection = Input.get_axis("Left","Right")
	
	if Input.is_action_pressed("Down") and is_on_floor():
		Crouching = true
		CollisionShape.disabled = true
		CrouchCollisionShape.disabled = false
	elif !Input.is_action_pressed("Down"):
		Crouching = false
		CollisionShape.disabled = false
		CrouchCollisionShape.disabled = true
	
	if is_on_wall_only() and velocity.y > 0 and !Input.is_action_pressed("Down"):
		velocity.y = 0
		Climbing = true
	else:
		Climbing = false
	
	if not is_on_floor():
		velocity.y += JumpGravity() * delta
		
	if InputDirection != 0 and !Dead and !Crouching:
		velocity.x = move_toward(velocity.x, InputDirection * Speed, Acceleration * delta)
	elif InputDirection !=0 and !Dead and Crouching:
		velocity.x = move_toward(velocity.x, InputDirection * CrouchSpeed, Acceleration * delta)
	elif InputDirection == 0 and !Dead:
		velocity.x = move_toward(velocity.x, 0, Friction * delta)
	elif Dead:
		InputDirection = 0
		velocity.x = move_toward(velocity.x, 0, Friction/2 * delta)

	if Input.is_action_just_pressed("Up") and !Dead:
		JumpBufferTimer.start()
	
	if (is_on_floor() or !CoyoteTimer.is_stopped()) and !JumpBufferTimer.is_stopped():
		velocity.y = -JumpStrength
	
	if Input.is_action_just_released("Up") and velocity.y < 0:
		velocity.y = -JumpStrength / 4
	
	var WasOnFloor = is_on_floor()
	
	Animations(InputDirection)
	move_and_slide()
	ScreenShake(delta)
	
	if WasOnFloor and !is_on_floor():
		CoyoteTimer.start()
	

func Animations(InputDirection):
	
	if InputDirection < 0 and !Dead:
		Sprite.flip_h = true
	elif InputDirection > 0 and !Dead:
		Sprite.flip_h = false
	
	if is_on_floor() and InputDirection == 0 and !Dead and !Crouching and !Climbing:
		Sprite.play("Idle")
	elif is_on_floor() and InputDirection != 0 and !Dead and !Crouching and !Climbing:
		Sprite.play("Run")
	elif not is_on_floor() and velocity.y < 0 and !Dead:
		Sprite.play("Jump")
	elif not is_on_floor() and velocity.y > 0 and !Dead and !Crouching and !Climbing:
		Sprite.play("Fall")
	elif Crouching and InputDirection == 0 and !Dead and !Climbing:
		Sprite.play("Crouch")
	elif Crouching and InputDirection != 0 and !Dead and !Climbing:
		Sprite.play("CrouchWalk")
	elif Climbing and !Dead:
		Sprite.play("Climb")
	elif Dead:
		Sprite.play("Dead")
		
func  Die():
	Dead = true
	var FadeTweenOut = create_tween()
	FadeTweenOut.tween_property(Fade, "color", Color(0.0, 0.0, 0.0, 1.0), FadeTime)
	FadeTweenOut.play()
	await FadeTweenOut.finished
	await get_tree().create_timer(FadeTime).timeout
	self.position = SpawnPoint
	Dead = false	
	var FadeTweenIn = create_tween()
	FadeTweenIn.tween_property(Fade, "color", Color(0.0, 0.0, 0.0, 0.0), FadeTime*2)
	FadeTweenIn.play()

func ScreenShake(delta):
	TimePassed += delta * 500
	if ScreenShaking:
		Camera.position.x = CameraPos.x + NewNoise.get_noise_2d(TimePassed, 0) * 20
		Camera.position.y = CameraPos.y + NewNoise.get_noise_2d(0, TimePassed) * 20
		Camera.drag_horizontal_enabled = false
		Camera.drag_vertical_enabled = false
	else:
		Camera.position.y = move_toward(Camera.position.y, CameraPos.y, 5)
		Camera.position.x = move_toward(Camera.position.x, CameraPos.x, 5)
		Camera.drag_horizontal_enabled = true
		Camera.drag_vertical_enabled = true
