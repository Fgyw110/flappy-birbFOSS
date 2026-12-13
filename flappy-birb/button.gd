extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("pressed",click)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func click():
	get_tree().change_scene_to_file("res://Menu.tscn")
