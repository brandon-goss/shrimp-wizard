class_name PlayerStateCrouch extends PlayerState

@export var deceleration_rate : float = 10

## --- WHAT HAPPENS WHEN THIS STATE IS INITIALIZED? --- ##
func init() -> void:
	pass
	
## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	## -- PLAY ANIMATION -- ##
	player.animation_player.play( "crouch" )
	
	player.collision_stand.disabled = true
	player.da_stand.disabled = true	
	player.collision_crouch.disabled = false
	player.da_crouch.disabled = false
	pass	
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	player.collision_stand.set_deferred( "disabled", false )
	player.da_stand.set_deferred( "disabled", false )
	player.collision_crouch.set_deferred( "disabled", true )
	player.da_crouch.set_deferred( "disabled", true )
	pass	
	
## --- WHAT HAPPENS WHEN AN INPUT IS PRESSED? --- ##
func handle_input( _event : InputEvent ) -> PlayerState:
	if _event.is_action_pressed( "dash" ) and player.can_dash():
		return dash
	if _event.is_action_pressed( "attack" ):
		return attack
	if _event.is_action_pressed( "jump" ):
		player.one_way_platform_shapecast.force_shapecast_update()
		if player.one_way_platform_shapecast.is_colliding() == true:
			player.position.y += 4
			return fall
		else:
			return jump
	if _event.is_action_pressed( "action" ) and player.can_morph():
		return ball			
	return next_state
	
## --- WHAT HAPPENS EACH PROCESS TICK IN THIS STATE? --- ##
func process( _delta : float ) -> PlayerState:
	if player.direction.y <= 0.5:
		return idle
	return next_state
	
## --- WHAT HAPPENS EACH PHYSICS_PROCESS TICK IN THIS STATE? --- ##
func physics_process( _delta : float ) -> PlayerState:
	player.velocity.x -= player.velocity.x * deceleration_rate * _delta 
	if player.is_on_floor() == false:
		return fall	
	return next_state	
