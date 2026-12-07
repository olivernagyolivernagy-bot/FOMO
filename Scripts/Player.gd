extends CharacterBody2D

@export var Acceleration := 750
@export var Speed := 200
@export var Friction := 500
@export var Gravity := 700
@export var FallGravity := 1650
@export var JumpStrength := 325
@export var FadeTime := 1

@onready var CoyoteTimer = $CoyoteTime
@onready var Sprite = $Sprite
@onready var Fade = $FadeRect
	
var Dead = false

func JumpGravity():
	if velocity.y < 0:
		return Gravity
	return FallGravity
	
func _physics_process(delta: float) -> void:
	var InputDirection = Input.get_axis("Left","Right")
	
	if not is_on_floor():
		velocity.y += JumpGravity() * delta
		
	if InputDirection != 0 and !Dead:
		velocity.x = move_toward(velocity.x, InputDirection * Speed, Acceleration * delta)
	elif InputDirection == 0 and !Dead:
		velocity.x = move_toward(velocity.x, 0, Friction * delta)
	elif Dead:
		InputDirection = 0
		velocity.x = move_toward(velocity.x, 0, Friction/2 * delta)

			
	if Input.is_action_just_released("Up") and velocity.y < 0:
		velocity.y = -JumpStrength / 4
	
	if Input.is_action_just_pressed("Up") and (is_on_floor() or !CoyoteTimer.is_stopped()):
		velocity.y = -JumpStrength
	
	var WasOnFloor = is_on_floor()
	
	
	
	Animations(InputDirection)
	move_and_slide()
	
	if WasOnFloor and !is_on_floor():
		CoyoteTimer.start()

func Animations(InputDirection):
	
	if InputDirection < 0 and !Dead:
		Sprite.flip_h = true
	elif InputDirection > 0 and !Dead:
		Sprite.flip_h = false
	
	if is_on_floor() and InputDirection == 0 and !Dead:
		Sprite.play("Idle")
	elif is_on_floor() and InputDirection != 0 and !Dead:
		Sprite.play("Run")
	elif not is_on_floor() and velocity.y < 0 and !Dead:
		Sprite.play("Jump")
	elif not is_on_floor() and velocity.y > 0 and !Dead:
		Sprite.play("Fall")
	elif Dead:
		Sprite.play("Dead")

func  Die():
	Dead = true
	var FadeTweenOut = create_tween()
	FadeTweenOut.tween_property(Fade, "color", Color(0.0, 0.0, 0.0, 1.0), FadeTime)
	FadeTweenOut.play()
	await FadeTweenOut.finished
	await get_tree().create_timer(FadeTime).timeout
	get_tree().reload_current_scene()
	
