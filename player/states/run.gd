class_name PlayerStateRun extends PlayerState


## --- WHAT HAPPENS WHEN THIS STATE IS INITIALIZED? --- ##
func init() -> void:
	pass
	
## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	## -- PLAY ANIMATION -- ##
	player.animation_player.play( "run" )
	pass	
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	pass	
	
## --- WHAT HAPPENS WHEN AN INPUT IS PRESSED? --- ##
func handle_input( _event : InputEvent ) -> PlayerState:
	if _event.is_action_pressed( "dash" ) and player.can_dash():
		return dash
	if _event.is_action_pressed( "attack" ):
		return attack	
	if _event.is_action_pressed( "jump" ):
		return jump	
	if _event.is_action_pressed( "action" ) and player.can_morph():
		return ball		
	return next_state
	
## --- WHAT HAPPENS EACH PROCESS TICK IN THIS STATE? --- ##
func process( _delta : float ) -> PlayerState:
	if player.direction.x == 0:
		return idle	
	elif player.direction.y >= 0.5:
		return crouch		
	return next_state
	
## --- WHAT HAPPENS EACH PHYSICS_PROCESS TICK IN THIS STATE? --- ##
func physics_process( _delta : float ) -> PlayerState:
	player.velocity.x = player.direction.x * player.move_speed 
	if player.is_on_floor() == false:
		return fall
	return next_state	
