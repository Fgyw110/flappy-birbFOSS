extends Wolrd

@export var TpPostiton : Node2D
@export var movetimer : Timer
@export var me : Enemy
@export var SHootinfMakr : Marker2D
@export var plr : Birb
@export var ending = false
@export var wall : TileMapLayer

@export var text : Array[Label]

var COODOWN = false
var bullet = preload("res://Objects/eneitys/bullet.tscn")

func _ready() -> void:
	movetimer.connect("timeout",_GAMBA)
	
	
func Shooting():
	var newBullet : Bullet = bullet.instantiate()
	add_child(newBullet)
	newBullet.global_position = SHootinfMakr.global_position
	newBullet.look_at(plr.global_position)
	newBullet.dir = me.global_position.direction_to(plr.global_position)
	print("DONEBANF")
	
func TPTP():
	var postitoTP : Marker2D = TpPostiton.get_children().pick_random()
	if postitoTP :
		me.global_position = postitoTP.global_position
	
func _GAMBA() :
	COODOWN = false
	var RNDO = randi_range(1,3)
	if RNDO == 1 :
		TPTP()
	elif RNDO == 2 :
		if SHootinfMakr :
			Shooting()
			await get_tree().create_timer(0.25).timeout
			Shooting()
			await get_tree().create_timer(0.25).timeout
			Shooting()
			await get_tree().create_timer(0.25).timeout
			Shooting()
			await get_tree().create_timer(0.25).timeout
			Shooting()
	elif  RNDO == 3:
		if SHootinfMakr :
			Shooting()
			TPTP()
			await get_tree().create_timer(0.25).timeout
			Shooting()
			TPTP()
			await get_tree().create_timer(0.25).timeout
			Shooting()
			TPTP()
			await get_tree().create_timer(0.25).timeout
			Shooting()
			TPTP()
			await get_tree().create_timer(0.25).timeout
			Shooting()
			TPTP()
			await get_tree().create_timer(0.25).timeout
			Shooting()
			TPTP()
			await get_tree().create_timer(0.25).timeout
			Shooting()
			TPTP()
			await get_tree().create_timer(0.25).timeout
			TPTP()
		
	print(RNDO)
	print("DONEGAMBA")

func _physics_process(_delta: float) -> void:
	if me :
		if ending == false :
			if COODOWN == false :
				COODOWN = true
				movetimer.start()
		elif ending == true :
			if wall and plr.control.crankLevel == 11 :
				wall.collision_enabled = false
			if text :
				if plr.control.crankLevel == 7:
					text[0].visible = true
				if plr.control.crankLevel == 8:
					text[0].visible = true
					text[1].visible = true
				if plr.control.crankLevel == 9:
					text[0].visible = true
					text[1].visible = true
					text[2].visible = true
				if plr.control.crankLevel == 10:
					text[0].visible = true
					text[1].visible = true
					text[2].visible = true
					text[3].visible = true
				
	if me  == null and COODOWN == false and ending:
		COODOWN = true
		$ColorRect.visible = true
		await get_tree().create_timer(3).timeout
		get_tree().change_scene_to_file("uid://duw2rebporao1")
	elif me == null and ending == false:
		get_tree().change_scene_to_file("uid://cc3ms2qwkkwh2")
