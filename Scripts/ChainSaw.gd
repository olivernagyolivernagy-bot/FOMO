extends Area2D

@export var Volume = false

@onready var Sprite = $Sprite
@onready var VolumeSprite = $NoiseSprite

func _process(delta: float) -> void:
	Sprite.play("On")
	VolumeSprite.play("default")
	if Volume:
		VolumeSprite.visible = true

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.Die()

func _on_noise_area_body_entered(body: Node2D) -> void:
	if body.name == "Player" and Volume:
		body.Speed = body.Speed / 4
		body.ScreenShaking = true

func _on_noise_area_body_exited(body: Node2D) -> void:
	if body.name == "Player" and Volume:
		body.Speed = body.Speed * 4
		body.ScreenShaking = false
