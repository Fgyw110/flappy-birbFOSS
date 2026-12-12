extends Node2D

@export var plr :Birb 

@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"

var falling = true

func _physics_process(_delta: float) -> void:
	if  plr :
		self.scale.x =  plr.direction
		if plr.usingMove == false:
			rotation = 0
			if Input.is_action_just_pressed("click"):
				falling = true
				animation_player.stop()
				animation_player.play("Jump")
				await animation_player.animation_finished
				if plr.is_on_floor() == false :
					animation_player.play("New fall")
					await animation_player.animation_finished
					if plr.is_on_floor() == false :
						animation_player.play("New falling")
				
			if not plr.is_on_floor() and falling == false:
				falling = true
				animation_player.play("New fall")
				await animation_player.animation_finished
				if plr.is_on_floor() == false :
					animation_player.play("New falling")
				
			if plr.is_on_floor() and falling == true:
				animation_player.stop()
				falling = false
				animation_player.play("land")
				$"../St1FootstepSfx323053".play()
				await animation_player.animation_finished
				if plr.is_on_floor() :
					animation_player.play("idle")
