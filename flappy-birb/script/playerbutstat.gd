extends Birb

@export var FallPoint : Marker2D
@export var HightPoint : Marker2D
var backPoint

func _ready() -> void:
	backPoint = global_position.y

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if global_position.y >= FallPoint.global_position.y :
		global_position.y = backPoint
		
	if global_position.y <= HightPoint.global_position.y :
		global_position.y = backPoint

	if Input.is_action_just_pressed("click"):
		direction = 1
		print("Right")
	
	if direction and Input.is_action_just_pressed("click"):
		velocity.x = direction * SPEED
		velocity.y = JUMP_VELOCITY
		var soundtoplay : AudioStreamPlayer = flapsounds.get_children().pick_random()
		soundtoplay.play()
	elif is_on_floor() and not Input.is_action_just_pressed("click"):
		velocity = velocity.move_toward(Vector2.ZERO,750 * delta)
	move_and_slide()
