extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$play.connect("pressed",golcik)
	$play2.connect("pressed",open)

func open():
	$Panel.visible = true

func golcik():
	get_tree().change_scene_to_file("res://Scenes/gameplay/start.tscn")
