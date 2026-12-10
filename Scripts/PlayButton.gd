extends Control

@onready var Sprite = $PlayButton/AnimatedSprite2D
@onready var PlayButton = $PlayButton/Button
@onready var Camera = $Camera2D

@export var NewNoise: FastNoiseLite

var TimePassed = 0
var CameraPos = Vector2.ZERO
var Scene: PackedScene = preload("res://Scenes/Level.tscn")
var SceneInstance = Scene.instantiate()

func _ready() -> void:
	Sprite.play("Normal")
	CameraPos = Camera.position

func _process(delta: float) -> void:
	TimePassed += delta * 10
	Camera.position.x = CameraPos.x + NewNoise.get_noise_2d(TimePassed, 0) * 10
	Camera.position.y = CameraPos.y + NewNoise.get_noise_2d(0, TimePassed) * 10
	
	
func _on_button_pressed() -> void:
	get_tree().root.add_child(SceneInstance)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = SceneInstance
