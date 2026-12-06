extends CharacterBody2D

@export var Speed := 200
@export var SpeedCap := 100
@export var Friction := 250
@export var Gravity := 5000
@export var JumpStrength := 1000
@export var JumpSpeed := 500

@onready var Sprite = $Sprite

func _physics_process(delta: float) -> void:
	var InputDirection = Input.get_axis("Left","Right")
	
	if InputDirection != 0:
		velocity.x = velocity.x + Speed * InputDirection * delta
	elif InputDirection == 0:
		velocity.x = move_toward(velocity.x, 0, Friction * delta)
	velocity.x = clamp(velocity.x, -SpeedCap, SpeedCap)
	
	if not is_on_floor():
		velocity.y += Gravity * delta
	
	if Input.is_action_just_pressed("Up") and velocity.y < 0:
		velocity.y = JumpStrength / 4
	
	if Input.is_action_just_pressed("Up") and is_on_floor():
		velocity.y = -JumpStrength
		print("Penis")
		
	Animations()
	move_and_slide()	

func Animations():
	if velocity.x < 0:
		Sprite.flip_h = true
	elif velocity.x > 0:
		Sprite.flip_h = false
