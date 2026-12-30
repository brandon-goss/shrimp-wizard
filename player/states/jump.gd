class_name PlayerStateJump extends PlayerState

@export var jump_velocity : float = 450.0
@onready var jump_audio: AudioStreamPlayer2D = %JumpAudio


## --- WHAT HAPPENS WHEN THIS STATE IS INITIALIZED? --- ##
func init() -> void:
	pass
	
## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	## -- PLAY ANIMATION -- ##
	if player.is_on_floor():
		VisualEffects.jump_dust( player.global_position, player.z_index )
	else:
		VisualEffects.hit_dust( player.global_position )
	player.animation_player.play( "jump" )
	player.animation_player.pause()
	
	player.add_debug_indicator( Color.LIME_GREEN )

	do_jump()
	
	## --- CHECK IF THIS IS A BUFFER JUMP --- ##
	if player.previous_state == fall and not Input.is_action_pressed( "jump" ):
		await get_tree().physics_frame
		player.velocity.y *= 0.5
		player.change_state( fall )
	pass	
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	player.add_debug_indicator( Color.YELLOW )
	pass	
	
## --- WHAT HAPPENS WHEN AN INPUT IS PRESSED? --- ##
func handle_input( _event : InputEvent ) -> PlayerState:
	if _event.is_action_pressed( "dash" ) and player.can_dash():
		return dash
	if _event.is_action_pressed( "attack" ):
		if player.ground_slam and Input.is_action_pressed( "down" ):
			return ground_slam		
		return attack	
	if _event.is_action_released( "jump" ):
		return fall
	if _event.is_action_pressed( "action" ) and player.can_morph():
		return ball		
	return next_state
	
## --- WHAT HAPPENS EACH PROCESS TICK IN THIS STATE? --- ##
func process( _delta : float ) -> PlayerState:
	set_jump_frame()
	return next_state
	
## --- WHAT HAPPENS EACH PHYSICS_PROCESS TICK IN THIS STATE? --- ##
func physics_process( _delta : float ) -> PlayerState:
	if player.is_on_floor():
		return idle
	elif player.velocity.y >= 0:
		return fall
		
	player.velocity.x = player.direction.x * player.move_speed	
	return next_state	

func do_jump() -> void:
	if player.jump_count > 0:
		if player.double_jump == false:
			return
		elif player.jump_count > player.max_jump_count:
			return	
	
	player.jump_count += 1
	player.velocity.y = -jump_velocity
	jump_audio.play()
	pass	
	
func set_jump_frame() -> void:
	var frame : float = remap( player.velocity.y, -jump_velocity, 0.0, 0.0, 0.5)
	player.animation_player.seek( frame, true )
	pass
