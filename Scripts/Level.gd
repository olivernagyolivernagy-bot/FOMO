extends Node2D

@export var VolumeModifier = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if VolumeModifier:
		get_tree().set_group("ChainSaw", "Volume", true)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
