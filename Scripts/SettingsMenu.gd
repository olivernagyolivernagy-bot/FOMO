extends Node2D

@onready var BackgroundSprite = $BackgroundSprite

func _ready() -> void:
	BackgroundSprite.play("Normal")

func _process(delta: float) -> void:
	pass
