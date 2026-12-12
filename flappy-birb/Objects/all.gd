extends AudioStreamPlayer


func _ready() -> void:
	connect("finished",loop)

func loop() :
	play()

func changeMusic(path:AudioStream) -> void:
	stream = path
	play()

func stopMusic():
	stop()
