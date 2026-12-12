extends dialogute


@onready var bottem: Sprite2D = $"../bottem"

func _physics_process(_delta: float) -> void:
	if talking :
		bottem.visible = false
		plr.canAttack = true
