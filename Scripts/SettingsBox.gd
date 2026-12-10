extends Node2D

@onready var LevelLabel = $Label
@onready var SettingBox = $Sprite

signal Surpassed

@export var BreakForce = 5
@export var NewNoise: FastNoiseLite

var TimePassed = 0
var SettingValue = "Graphics"
var Value = 1
var SettingDamage = 0
var SettingSurpassed = false
var PosY = 0

func _ready() -> void:
	PosY = self.position.y

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	TimePassed += delta * 100

	if Value > 0 and Value <= 1 and !SettingSurpassed:
		LevelLabel.text = "Low"
	elif Value > 1 and Value <= 2 and !SettingSurpassed:
		LevelLabel.text = "Medium"
	elif Value > 2 and Value <= 3 and !SettingSurpassed:
		LevelLabel.text = "High"
	elif Value > 3 and Value <= 4 and !SettingSurpassed:
		LevelLabel.text = "Max"
	elif SettingSurpassed:
		LevelLabel.text = "ERROR"
		emit_signal("Surpassed",SettingValue)
		SettingBox.texture = preload("res://Assets/Sprites/UI/BrokenSettingBox.png")
	if SettingDamage >= BreakForce:
		SettingSurpassed = true
	
	if !SettingSurpassed:
		self.position.y = PosY + NewNoise.get_noise_2d(0, TimePassed) * SettingDamage * 3
	elif SettingSurpassed:
		self.position.y = PosY
	
func _on_increase_pressed() -> void:
	if Value < 4:
		Value += 1
	elif Value == 4:
		SettingDamage = SettingDamage + 1
	print(Value)
		

func _on_decrease_pressed() -> void:
	if Value > 1:
		Value = Value - 1 
	print(Value)
