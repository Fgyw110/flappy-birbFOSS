extends AnimationPlayer
@onready var area_2d: Area2D = $"../Area2D"
@onready var camera_2d: Camera2D = $"../Camera2D"
@export var plyer : Birb

func _on_area_2d_body_entered(_body: Node2D) -> void:
	play("new_animation")
	area_2d.queue_free()
	plyer.can_Move = false
	var currcam = get_viewport().get_camera_2d()
	if currcam:
		camera_2d.make_current()
	await animation_finished
	plyer.can_Move = true
	currcam.make_current()
