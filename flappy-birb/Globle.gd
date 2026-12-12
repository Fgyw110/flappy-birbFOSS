extends Node


var shakeset = true

@onready var music : AudioStreamPlayer = All

func _ready() -> void:
	music.connect("finished",loop)

func loop() :
	music.play()

func changeMusic(path:AudioStream) -> void:
	if path and music.stream != path :
		music.stream = path
		music.play()

func stopMusic():
	music.stop()
