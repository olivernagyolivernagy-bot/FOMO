extends Area2D

func _on_body_entered(body: Node2D) -> void:
	print(body," fell into void")
	if body.name == "Player":
		body.Die()
	
