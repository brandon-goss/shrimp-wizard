class_name PlayerStateDeath extends PlayerState

const DEATH_AUDIO = preload("uid://cr1aft0unx8v6")


## --- WHAT HAPPENS WHEN THIS STATE IS INITIALIZED? --- ##
func init() -> void:
	pass
	
## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	## -- PLAY ANIMATION -- ##
	player.animation_player.play( "death" )
	Audio.play_spatial_sound( DEATH_AUDIO, player.global_position )
	Audio.play_music( null )
	await player.animation_player.animation_finished
	PlayerHud.show_game_over()
	pass	
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	pass	
	
## --- WHAT HAPPENS WHEN AN INPUT IS PRESSED? --- ##
func handle_input( _event : InputEvent ) -> PlayerState:
	return null
	
## --- WHAT HAPPENS EACH PROCESS TICK IN THIS STATE? --- ##
func process( _delta : float ) -> PlayerState:
	return null
	
## --- WHAT HAPPENS EACH PHYSICS_PROCESS TICK IN THIS STATE? --- ##
func physics_process( _delta : float ) -> PlayerState:
	player.velocity.x = 0
	return null	
