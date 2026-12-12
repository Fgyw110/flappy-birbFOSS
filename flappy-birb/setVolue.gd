extends Node2D


@onready var pontcenter: Marker2D = $pontcenter
@onready var pointknob: Marker2D = $pontcenter/Sprite2D2/Pointknob
@onready var middel: Marker2D = $middel
@export var soundname: String
@export var labe: Label

var lastButtonHoverd = 0
var testRot = 0
var volumelevle = 100
var follow = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var mousedis = get_global_mouse_position().distance_to(pontcenter.global_position)
	
	labe.text = str(volumelevle)
	
	if mousedis < 50 and Input.is_action_just_pressed("click"):
		follow = true
	if Input.is_action_just_released("click"):
		follow = false
	if follow :
		var ang := get_global_mouse_position().angle_to_point(pontcenter.global_position) - PI / 2
		var d : Vector2 = (pointknob.global_position - pontcenter.global_position)
		var a = middel.position.angle_to(d)
		var doneang = round(remap(a,-PI,PI,0,100))
		
		var fnag = lerp_angle(pontcenter.rotation,ang,0.3)
		
		print(ang)
		
		pontcenter.rotation = clamp(fnag,0,6.28)
		
		volumelevle = doneang 
		
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index(soundname),linear_to_db(volumelevle / 100))
