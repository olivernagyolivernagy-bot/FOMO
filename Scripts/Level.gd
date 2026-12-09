extends Node2D

@onready var BrigtnessRect = $BrightnessRect

@export var VolumeModifier = false
@export var BrightnessModifier = false
@export var GraphicsModifier = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if VolumeModifier:
		get_tree().set_group("ChainSaw", "Volume", true)
	if BrightnessModifier:
		BrigtnessRect.visible = true
	if GraphicsModifier:
		Engine.max_fps = 12
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
