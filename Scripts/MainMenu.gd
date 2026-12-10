extends Control

@onready var Sprite = $PlayButton/AnimatedSprite2D
@onready var PlayButton = $PlayButton/Button
@onready var Background = $SettingsMenu/BackgroundSprite
@onready var Camera = $Camera2D
@onready var VolumeSlider = $Volume
@onready var BrightnessSlider = $Brightness
@onready var GraphicsBox = $Graphics

@export var NewNoise: FastNoiseLite

var CameraPos = Vector2.ZERO
var VolumeSurpassed = false
var BrightnessSurpassed = false
var TimePassed = 0
var Scene: PackedScene = preload("res://Scenes/Level.tscn")
var SceneInstance = Scene.instantiate()

func _process(delta: float) -> void:
	TimePassed += delta * 10
	Camera.position.x = CameraPos.x + NewNoise.get_noise_2d(TimePassed, 0) * 10
	Camera.position.y = CameraPos.y + NewNoise.get_noise_2d(0, TimePassed) * 10
	
func _ready() -> void:
	CameraPos = Camera.position
	Background.play("Normal")
	Sprite.play("Normal")
	VolumeSlider.connect("Surpassed",SettingSurpassed)
	BrightnessSlider.connect("Surpassed",SettingSurpassed)
	GraphicsBox.connect("Surpassed",SettingSurpassed)

func _on_button_pressed() -> void:
	get_tree().root.add_child(SceneInstance)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = SceneInstance

func SettingSurpassed(Value):
	if Value == "Volume":
		VolumeSurpassed = true
		SceneInstance.VolumeModifier = true
		print("Volume Surpassed")
	if Value == "Brightness":
		BrightnessSurpassed = true
		SceneInstance.BrightnessModifier = true
		print("Brightness Surpassed")
	if Value == "Graphics":
		SceneInstance.GraphicsModifier = true
		print("Graphics Surpassed")
