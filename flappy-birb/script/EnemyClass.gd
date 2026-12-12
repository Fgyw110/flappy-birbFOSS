extends CharacterBody2D
class_name Enemy

@export var Health :float = 10.0
@export var AttackDamage = 1

enum Types {Ground,Hover}   
enum Smart {Stand,Follow}  
enum AttackType {Touch,shoot}  

@export var Type = Types.Ground
@export var SmartLevel = Smart.Follow
@export var Attack = AttackType.Touch

@export var Speed = 2500.0
@export var Dis : float = 50.0
@export var cooldown = 1.0

@export var mincranklevelweekness = 1
@export var maxcranklevelweekness = 1

var crankweekness

@export var plr : Birb
@export var world : Wolrd

@export var HitBox : Area2D

var funnyshader = preload("uid://bxj5pgekufo7s")
var shaderhHit = ShaderMaterial.new()


var canmove = true
var ded = false
var attackDB = false

var bullet = preload("res://Objects/eneitys/bullet.tscn")

@export var attachDBtimer : Timer

@export var sprite : Sprite2D
@export var Labe : Label

@export var canHoverRot : bool = true
@export var lastboss : bool = false

@export var shootpoivt : Marker2D

signal Shoot

func dead():
	ded = true
	world.enemyKilled = world.enemyKilled  + 1
	

func knockBack(dir:Vector2,Amount:float):
	shaderhHit.set_shader_parameter("active", true)
	world.comboCount += 1
	canmove = false
	velocity = dir * Amount
	print(Health)
	await get_tree().create_timer(0.35).timeout
	shaderhHit.set_shader_parameter("active", false)
	canmove = true

func CDTIMER():
	attackDB = false
	print("donCD")

func _ready() -> void:
	self.add_to_group("Enemys")
	shaderhHit.shader = funnyshader
	sprite.material = shaderhHit
	crankweekness = randi_range(mincranklevelweekness,maxcranklevelweekness)
	if attachDBtimer != null :
		attachDBtimer.connect("timeout",CDTIMER)

func Shooting():
	Shoot.emit()
	var newBullet : Bullet = bullet.instantiate()
	world.add_child(newBullet)
	newBullet.global_position = shootpoivt.global_position
	newBullet.look_at(plr.global_position)
	newBullet.dir = global_position.direction_to(plr.global_position)
	print("DONEBANF")

func _physics_process(delta: float) -> void:
	
	Labe.text = str(crankweekness)
	
	if not is_on_floor() and Type == Types.Ground:
		velocity += get_gravity() * delta
	
	if SmartLevel == Smart.Follow :
		for i in get_tree().root.get_children() :
			if i is Birb :
				plr = i
				
	if HitBox != null and Attack == AttackType.Touch :
		for  hit in HitBox.get_overlapping_bodies() :
			if hit is Birb and plr.usingMove == false and attackDB == false and  attachDBtimer != null:
				plr.Health -= AttackDamage
				print("ow")
				attackDB = true
				attachDBtimer.start()
				
	if Attack == AttackType.shoot and attachDBtimer != null and attackDB == false and global_position.distance_to(plr.global_position) < Dis:
		attackDB = true
		attachDBtimer.start()
		Shooting()

	
	if canmove == false :
		velocity = velocity.move_toward(Vector2.ZERO,750 * delta)
	elif canmove == true and SmartLevel == Smart.Follow and plr and global_position.distance_to(plr.global_position) <= Dis: 
		if Type == Types.Hover:
			if lastboss == false:
				velocity = global_position.direction_to(plr.global_position) * Speed * delta
			else :
				if global_position.distance_to(plr.global_position) <= 75 :
					velocity -= global_position.direction_to(plr.global_position) * Speed * delta
					#print("LEAVE")
				elif global_position.distance_to(plr.global_position) >= 85 :
					#print("GO")
					velocity = global_position.direction_to(plr.global_position) * Speed * delta
			if canHoverRot :
				look_at(plr.global_position)
			else :
				if plr.global_position.x  - global_position.x < 0 and  sprite.get_children().size() == 0 :
					sprite.flip_h = true
				else :
					sprite.scale.x = -clamp(plr.global_position.x - global_position.x ,-1,1)
		elif Type == Types.Ground:
			velocity.x = global_position.direction_to(plr.global_position).x * Speed * delta
			if plr.global_position.x  - global_position.x < 0 :
				sprite.flip_h = true
			else : sprite.flip_h = false
	
	if Health < 1 and ded == false :
		dead()
		queue_free()
	
	move_and_slide()
