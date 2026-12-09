extends Control

@onready var Sprite = $PlayButton/AnimatedSprite2D
@onready var PlayButton = $PlayButton/Button

var Scene: PackedScene = preload("res://Scenes/Level.tscn")
var SceneInstance = Scene.instantiate()

func _ready() -> void:
	Sprite.play("Normal")

func _on_button_pressed() -> void:
	get_tree().root.add_child(SceneInstance)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = SceneInstance
