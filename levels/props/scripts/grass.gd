extends Node2D

@onready var animation_player : AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	play_randomized( "default")
	pass


func play_randomized(animation_name : String):
	randomize()
	animation_player.play(animation_name)
	var offset : float = randf_range(0, animation_player.current_animation_length)
	animation_player.advance(offset)
