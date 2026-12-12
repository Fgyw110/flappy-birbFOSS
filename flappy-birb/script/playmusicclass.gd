extends Node2D
class_name musictoplay

@export var musicToPlay : AudioStream
@export var playinge = true

var db = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if playinge :
		All.changeMusic(musicToPlay)
	elif playinge == false :
		All.stopMusic()

func _physics_process(_delta: float) -> void:
	if playinge and db == false :
		db = true
		All.changeMusic(musicToPlay)
	elif playinge == false :
		All.stopMusic()
