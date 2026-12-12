extends Node2D

@onready var eye : Node2D = self.get_children()[0]

@export var Maxdis = 15

func _process(_delta: float) -> void:
	var mousePos = get_local_mouse_position()
	var dir = Vector2.ZERO.direction_to(mousePos)
	var dis  = mousePos.length()
	eye.position = dir * min(dis, Maxdis)
