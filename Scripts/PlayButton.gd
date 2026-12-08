extends Control

@onready var Sprite = $PlayButton/AnimatedSprite2D
@onready var PlayButton = $PlayButton/Button

func _ready() -> void:
	Sprite.play("Normal")

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Level.tscn")
