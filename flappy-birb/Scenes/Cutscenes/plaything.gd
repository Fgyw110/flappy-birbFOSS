extends Node2D
@onready var textbox: AnimationPlayer = $textbox


# Called when the node enters the scene tree for the first time.

@export var toGo := "uid://c2so1eqfdnfub"

func _ready() -> void:
	await get_tree().create_timer(0.1).timeout
	textbox.play("scene")
	await textbox.animation_finished
	get_tree().call_deferred("change_scene_to_file",toGo)
