extends Control

@export var plr :Birb 
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var area_2d: Area2D = $"../Area2D"
@onready var cranklvl: Label = $"../cranklvl"
@onready var pontcenter: Marker2D = $"../pontcenter"
@onready var pointknob: Marker2D = $"../pontcenter/Sprite2D2/Pointknob"
@onready var middel: Marker2D = $"../middel"
@onready var mid: Sprite2D = $"../pontcenter/Sprite2D2"
@onready var center: Sprite2D = $"../bottem"
@onready var comboText: Label = $"../combo"
@onready var combo_timer: Timer = $"../comboTimer"
@onready var progress_barCombo : ProgressBar = $"../ProgressBar"
@onready var health: ProgressBar = $"../health"
@onready var gich: AnimatedSprite2D = $"../bottem/AnimatedSprite2D"
@export var cAM : Camera2D
@export var maxshake = 10.0
@export var shakefade = 10.0
var _shakestgth = 0.0

var lastButtonHoverd = 0
var poivteBTTN = null

var stateOfButton = "Up"

var DashAmout = 175
var DashAmoutOff = -50

var added_aout = 1.0


var hit = false
var onPivote = false
var closeToPoivt = false

var ButtonsToUse = false

var crankLevel := 0.0
var currcrank := 0.0
var lastvalue = 0
var combo = 0
var lastchanceComboLeft = 4

var phasecranks :Array[float] = [25.0,50.0,75.0,99.0]
var phasecrankcurr = 1

var where_to_hitY = 0
var where_to_hitX = 0

var infomousetthing = {}

var mousemoved = false

var testRot = 0

var buttionlist : Dictionary = {
	"Up" : {"RU" :"Clock",  "LU" : "CounterClock" },
	"Down" : {"LD" :"Clock","RD" : "CounterClock" },
	"Left" : {"LU" :"Clock","LD" : "CounterClock" },
	"Right" : {"RD":"Clock","RU" : "CounterClock" },
	"RU" : {"Right" :"Clock","Up" : "CounterClock" },
	"RD" : {"Down" :"Clock","Right" : "CounterClock" },
	"LD" : {"Left" :"Clock","Down" : "CounterClock" },
	"LU" : {"Up" :"Clock","Left" : "CounterClock" },
}

func ResertStats():
	testRot = 0
	lastButtonHoverd = null
	poivteBTTN = null
	plr.Holding = false
	lastButtonHoverd = 0
	infomousetthing = {}
	currcrank = 0.0
	pontcenter.rotation = 0
	lastvalue = 0
	phasecrankcurr = 1
	mid.visible = false
	center.visible = false
	mousemoved = false
	cranklvl.visible = false

func CAmShatke() -> void:
	if Globle.shakeset :
		_shakestgth = maxshake
	$Crank.play()

func _ready() -> void:
	combo_timer.connect("timeout",resetCombo)
	progress_barCombo.max_value = combo_timer.wait_time
	health.max_value = plr.MaxHealth
	cranklvl.visible = false
	
func resetCombo():
	if combo != 0 and lastchanceComboLeft != 0 :
		combo -= 1
		lastchanceComboLeft -= 1
	elif combo == 0 or lastchanceComboLeft == 0 :
		combo = 0
		combo_timer.stop()
		lastchanceComboLeft = 4

func _physics_process(delta: float) -> void:
	if plr:
		
		if cAM :
			
			maxshake = crankLevel
			
			if _shakestgth > 0:
				_shakestgth = lerp(_shakestgth,0.0,shakefade * delta / Engine.time_scale)
				cAM.offset = Vector2(randf_range(-_shakestgth,_shakestgth),randf_range(-_shakestgth,_shakestgth))
		
		comboText.text = "Combo:" + str(combo)
		
		progress_barCombo.value = combo_timer.time_left
		
		health.value = plr.Health
		
		$Crank.pitch_scale = 1 + (crankLevel * 0.1)
		
		if combo >= 11  and plr.Health < plr.MaxHealth:
			if combo == 11 :
				combo = 0
			else : combo -= 11
			plr.Health += 1
		
		if plr.Ded == false and not plr.usingMove and  plr.button.button_pressed and stateOfButton == "Down" and plr.canAttack:
			
			cranklvl.visible = true
			
			cranklvl.text = str(round(crankLevel))
			
			plr.velocity = Vector2.ZERO
			
			if mousemoved == false:
				mousemoved = true
				var get_vewisize = get_viewport().get_visible_rect().size
				var centerX = get_vewisize.x / 2
				var centerY = get_vewisize.y / 2
				
				get_viewport().warp_mouse(Vector2(centerX,centerY))
			
			crankLevel = 0.0
			
			mid.visible = true
			center.visible = true
			
			#@NADLABS for the tut for me to make the base
			
			var ang := get_global_mouse_position().angle_to_point(global_position) - PI / 2
			var d : Vector2 = (pointknob.global_position - global_position)
			var a = middel.position.angle_to(d)
			var doneang = round(remap(a,-PI,PI,0,360))
			pontcenter.rotation = ang
			
			var somediffrentsagle = angle_difference(deg_to_rad(lastButtonHoverd), deg_to_rad(doneang))
			

			print(currcrank)
			
			lastButtonHoverd = doneang
			
			testRot += somediffrentsagle
			
			if abs(testRot) >= TAU :
				print("YAY" + str(testRot))
				CAmShatke()
				if testRot > 0 :
					currcrank = clamp(currcrank + added_aout,-11.0,11.0)
				elif testRot < 0 :
					currcrank = clamp(currcrank - added_aout,-11.0,11.0)
				testRot = 0
				
			
			crankLevel = abs(currcrank)
			
			if crankLevel >= 7 :
				gich.visible = true
				gich.play()
				print("OWGITHEF")
			elif crankLevel < 7 : gich.visible = false
			
			if crankLevel > 11.0 :
				crankLevel = 11.0
			elif  crankLevel < -10.0 :
				crankLevel = -11.0
			
			
			plr.Holding = true
			if ButtonsToUse :
				for i in self.get_children() :
					if i is Button and i.is_hovered() == true :
						lastButtonHoverd = i.name

		
		if plr.button.button_pressed == false and stateOfButton == "Up" and plr.Holding == true:
			if ButtonsToUse :
				CheckBttn()
			else : RotNoButtonDash()
			print(lastButtonHoverd)
			ResertStats()
			
		if area_2d :
			if plr.usingMove and hit == true :
				for i in area_2d.get_overlapping_bodies():
					if i is Enemy:
						print(i.name)
						if i.crankweekness == crankLevel :
							i.Health -= (1 + (crankLevel * 0.1)) * 2
						elif i.crankweekness - crankLevel == 1 or i.crankweekness - crankLevel == -1:
							i.Health -= (1 + (crankLevel * 0.1)) * 1.5
						else : i.Health -= 1 + (crankLevel * 0.1)
						where_to_hitX = plr.direction
						if plr.global_position.y < i.global_position.y :
							where_to_hitY = 1
						else : where_to_hitY = -1
						i.knockBack(Vector2(where_to_hitX,where_to_hitY),250)
						hit = false
						combo += 1
						combo_timer.start()

func _on_button_button_down() -> void:
	stateOfButton = "Down"


func _on_button_button_up() -> void:
	stateOfButton = "Up"

func dash(DIR,VEC):
	if ButtonsToUse :
		if plr and plr.direction == 1 and VEC == "L":
			plr.direction = -1
		elif plr and plr.direction == -1 and VEC == "R":
			plr.direction = 1
		elif VEC == "U":
			if plr and plr.direction == 1:
				plr.birbs_body.rotation = -90
			else : plr.birbs_body.rotation = 90
		elif VEC == "D":
			if plr and plr.direction == 1:
				plr.birbs_body.rotation = 90
			else : plr.birbs_body.rotation = -90
			
		plr.usingMove = true
		animation_player.play("dash")
		
		if DIR == "H":
			if VEC == "L" :
				plr.velocity.x = -1* DashAmout - (DashAmout  * crankLevel)
				plr.velocity.y = DashAmoutOff
			if VEC == "R" :
				plr.velocity.x = 1* DashAmout + (DashAmout  * crankLevel)
				plr.velocity.y = DashAmoutOff
		if DIR == "V":
			if VEC == "D":
				plr.velocity.y = DashAmout + (DashAmout  * crankLevel)
				plr.velocity.x = 0
			elif VEC == "U":
				plr.velocity.y = -DashAmout - (DashAmout  * crankLevel)
				plr.velocity.x = 0
				
		if DIR == "DD":
			if VEC == "R":
				plr.velocity.y = DashAmout + (DashAmout  * crankLevel)
				plr.velocity.x = 1* DashAmout + (DashAmout  * crankLevel)
			elif VEC == "L":
				plr.velocity.y = DashAmout + (DashAmout  * crankLevel)
				plr.velocity.x = -1* DashAmout - (DashAmout  * crankLevel)
		if DIR == "DU":
			if VEC == "R":
				plr.velocity.y = -DashAmout - (DashAmout  * crankLevel)
				plr.velocity.x = 1* DashAmout + (DashAmout  * crankLevel)
			elif VEC == "L":
				plr.velocity.y = -DashAmout - (DashAmout  * crankLevel)
				plr.velocity.x = -1* DashAmout - (DashAmout  * crankLevel)
	elif  ButtonsToUse == false and global_position.distance_to(get_global_mouse_position()) > 10:
		if plr and plr.direction == 1 and lastButtonHoverd > 179 :
			plr.direction = -1
		elif plr and plr.direction == -1 and lastButtonHoverd < 179:
			plr.direction = 1
		plr.velocity = plr.global_position.direction_to(pointknob.global_position)*(((DashAmout * 2)+(DashAmout*crankLevel)))
		plr.birbs_body.rotation = ((plr.birbs_body.global_position - pointknob.global_position) * -plr.direction).angle() 
		plr.usingMove = true
		animation_player.play("dash")
		hit = true
	
	await animation_player.animation_finished
	plr.usingMove = false

func RotNoButtonDash():
	if plr.usingMove == false:
		dash(null,null)

func CheckBttn() :
	hit = true
	if plr.usingMove == false:
		if lastButtonHoverd == "Right":
			dash("H","R")
			where_to_hitY = 1
			where_to_hitX = 1
		if lastButtonHoverd == "Left":
			dash("H","L")
			where_to_hitY = 1
			where_to_hitX = -1
		if lastButtonHoverd == "Up":
			dash("V","U")
			where_to_hitY = -1
			where_to_hitX = 0
		if lastButtonHoverd == "Down":
			dash("V","D")
			if plr.is_on_floor() :
				where_to_hitY = -1
			else :
				where_to_hitY = -1
			where_to_hitX = 0
		
		if lastButtonHoverd == "RD":
			dash("DD","R")
			where_to_hitY = 1
			where_to_hitX = 1
		if lastButtonHoverd == "LD":
			dash("DD","L")
			where_to_hitY = 1
			where_to_hitX = -1
		if lastButtonHoverd == "RU":
			dash("DU","R")
			where_to_hitY = -1
			where_to_hitX = 1
		if lastButtonHoverd == "LU":
			dash("DU","L")
			where_to_hitY = -1
			where_to_hitX = -1
