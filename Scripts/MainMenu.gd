extends Control

@onready var Sprite = $PlayButton/AnimatedSprite2D
@onready var PlayButton = $PlayButton/Button
@onready var Background = $SettingsMenu/BackgroundSprite

@onready var VolumeSlider = $Volume

var VolumeSurpassed = false

var Scene: PackedScene = preload("res://Scenes/Level.tscn")
var SceneInstance = Scene.instantiate()

func _ready() -> void:
	Background.play("Normal")
	Sprite.play("Normal")
	VolumeSlider.connect("Surpassed",SettingSurpassed)
	

func _on_button_pressed() -> void:
	get_tree().root.add_child(SceneInstance)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = SceneInstance

func SettingSurpassed(Value):
	if Value == "Volume":
		VolumeSurpassed = true
		SceneInstance.VolumeModifier = true
		print("Volume Surpassed")
		

	
