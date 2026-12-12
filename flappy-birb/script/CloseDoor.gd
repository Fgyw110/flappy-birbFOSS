extends Area2D
class_name DoorTrap

@export var doorPart : TileMapLayer
@export var world : Wolrd
@export var NeededKills : int = 1

@export var close = false

func _ready() -> void:
	pass # Replace with function body.

func GetHits():
	if self.get_overlapping_bodies() != [] and world.enemyKilled <NeededKills :
		for i in self.get_overlapping_bodies() :
			if i is Birb:
				close = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	GetHits()
	doorPart.visible = close
	doorPart.collision_enabled = close
	if world.enemyKilled >= NeededKills :
		close = false
