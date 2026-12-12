extends Area2D
class_name dialogute

@export var DialogueText = "Test"
@export var DialogeList : Array[String] = []
@export var labe : Label
@export var LevelToGo : String = ""
@export var start = false
@export var plr : Birb
@export var Wait = 5

@export var currDia = 0

var next = true
var talking = false

func _ready() -> void:
	connect("body_entered",Hit)
	process_mode = Node.PROCESS_MODE_ALWAYS
	
func Talk():
	if LevelToGo == "":
		plr.DialogueBox.text = "Birb:" + DialogeList[currDia] 
		plr.DialogueBox.visible = true
		await get_tree().create_timer(Wait).timeout
		if plr.DialogueBox.text == "Birb:" + DialogeList[currDia]  and not DialogeList.size() < currDia + 2:
			currDia = currDia + 1
			Talk()
		elif plr.DialogueBox.text == "Birb:" + DialogeList[currDia]  and DialogeList.size() < currDia + 2:
			plr.DialogueBox.text = ""
			plr.DialogueBox.visible = false
			currDia = 0
	

func Hit(body):
	if body is Birb and talking == false:
		talking = true
		if LevelToGo != "":
				get_tree().call_deferred("change_scene_to_file",LevelToGo)
		if start == true :
			labe.text = DialogueText
		else :
			if plr :
				Talk()
		
