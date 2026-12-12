extends AnimationPlayer

@onready var timer: Timer = $Timer
@export var sounds : Node2D
@export var makenice = true

func _physics_process(_delta: float) -> void:
	if timer.is_stopped() and makenice:
		timer.start()
		stop()
		play("Jump")
		sounds.get_children().pick_random().play()
