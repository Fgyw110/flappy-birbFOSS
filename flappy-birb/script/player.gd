extends CharacterBody2D
class_name Birb

const SPEED = 250
const JUMP_VELOCITY = -250.5
const MaxHealth = 10
var Health = MaxHealth

var direction = 1

@export var start = false
@export var canAttack = true
@export var DialogueBox : RichTextLabel
@onready var birbs_body: Node2D = $"Birbs body"
@export var flapsounds : Node2D
@onready var gli: AnimatedSprite2D = $gli
@onready var level_left: ProgressBar = $LevelLeft


var button: Button
var control: Control

var isLockedIn = false
var usingMove = false
var Holding = false
var Ded = false

func _ready() -> void:
	if start == false:
		button = $Button
		control = $Control
	level_left.max_value =  get_tree().get_nodes_in_group("Enemys").size()

var can_Move = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	
	level_left.value =  get_tree().get_nodes_in_group("Enemys").size()
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if Health <=0 and Ded == false :
		Ded = true
		if control :
			control.get_node("Ded").play()
		await get_tree().create_timer(2).timeout
		get_tree().reload_current_scene()
	
	gli.visible = Ded
	
	
	if Ded == false :
		if Input.is_action_just_pressed("click"):
			var side := get_global_mouse_position().x
			usingMove = false
			if side < global_position.x :
				direction = -1
				print("Moved Left")
			elif side > global_position.x :
				direction = 1
				print("Moved Right")
		
		if start == false and button.button_pressed :
			Engine.time_scale = 0.01
			control.visible = true
			isLockedIn = true
		else :
			Engine.time_scale = 1.0
			control.visible = false
			isLockedIn = true
		
		if direction and Input.is_action_just_pressed("click") and not button.button_pressed:
			velocity.x = direction * SPEED
			velocity.y = JUMP_VELOCITY
			var soundtoplay : AudioStreamPlayer = flapsounds.get_children().pick_random()
			soundtoplay.play()
		elif is_on_floor() and not Input.is_action_just_pressed("click"):
			velocity = velocity.move_toward(Vector2.ZERO,750 * delta)
			
		if can_Move :
			move_and_slide()
		
