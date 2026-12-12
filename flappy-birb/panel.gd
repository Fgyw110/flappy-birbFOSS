extends Panel

func _ready() -> void:
	$Cam.connect("pressed",clickOnCame)
	$Leave.connect("pressed",close)

func close():
	visible = false

func clickOnCame():
	Globle.shakeset = not Globle.shakeset
	$No.visible = not Globle.shakeset
