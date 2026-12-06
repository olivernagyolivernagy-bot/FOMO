extends Area2D

var On = true

@onready var Sprite = $Sprite

func _process(delta: float) -> void:
	if On:
		Sprite.play("On")
	elif !On:
		Sprite.play("Off")




func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.Die()
