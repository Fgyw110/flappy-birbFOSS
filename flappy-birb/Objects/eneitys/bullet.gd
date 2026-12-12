extends RigidBody2D
class_name Bullet

var speed = 5000

@onready var area_2d: Area2D = $Area2D
@onready var timer: Timer = $Timer
var dir = Vector2.ZERO

func _ready() -> void:
	timer.connect("timeout",Die)

func Die():
	call_deferred("queue_free")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	linear_velocity = dir * speed * delta
	
	for hit in area_2d.get_overlapping_bodies():
		if hit is Birb and hit.usingMove == false:
			hit.Health -= 1
			Die()
		
