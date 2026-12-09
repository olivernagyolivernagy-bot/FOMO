extends Node2D

@onready var SliderPoint = $SliderBall
@onready var SliderLabel = $Label
@onready var SliderButton = $SliderBall/Button
@onready var SliderBar = $SliderBar

@export var Value = "Volume"

@export var SliderLength := 96/2-2
@export var BreakFource = 500
@export var NewNoise: FastNoiseLite


signal Surpassed

var LimitSurpassed = false
var TimePassed = 0
var SliderYPos = 0
var Grabbed = false
var BreakDamage = 0
var CurrentValue = 0

func _process(delta: float) -> void:
	var XPos = get_local_mouse_position().x
	TimePassed += delta * 100
	
	if Grabbed:
		XPos = clamp(XPos, -SliderLength, SliderLength)
		SliderPoint.position.x = XPos
	
	CurrentValue = int(round((1+SliderPoint.position.x/SliderLength)*5))
	if  CurrentValue <= 10:
		SliderLabel.text = str(Value," ",CurrentValue)
	elif CurrentValue > 10:
		SliderLabel.text = str(Value," 11")

	if CurrentValue == 10 and Grabbed:
		BreakDamage += 1
	elif (CurrentValue < 10 and BreakDamage > 0) or(!Grabbed and BreakDamage > 0):
		BreakDamage -= 5
	
	if BreakDamage > BreakFource:
		SliderButton.disabled = true
		Grabbed = false
		SliderBar.texture = preload("res://Assets/Sprites/UI/BrockenSliderBar.png")
		SliderPoint.position.x = SliderPoint.position.x + 1000
		LimitSurpassed = true
		emit_signal("Surpassed",Value)
	
	SliderPoint.position.y = SliderYPos + NewNoise.get_noise_2d(0, TimePassed) * BreakDamage/40 

func _on_button_button_down() -> void:
	Grabbed = true

func _on_button_button_up() -> void:
	Grabbed = false
