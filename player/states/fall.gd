class_name PlayerStateFall extends PlayerState

@export var fall_gravity_multiplier : float = 1.165
@export var coyote_time : float = 0.125
@export var jump_buffer_time : float = 0.2

var coyote_timer : float = 0
var buffer_timer : float = 0
var fall_start_pos : Vector2 = Vector2.ZERO
@onready var land_audio: AudioStreamPlayer2D = %LandAudio

## --- WHAT HAPPENS WHEN THIS STATE IS INITIALIZED? --- ##
func init() -> void:
	pass
	
## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	fall_start_pos = player.global_position
	## -- PLAY ANIMATION -- ##
	player.animation_player.play( "jump" )
	player.animation_player.pause()
		
	player.gravity_multiplier = fall_gravity_multiplier
	
	## --- HANDLE JUMP COUNT --- ##
	if player.jump_count == 0:
		player.jump_count = 1
	
	var prev : PlayerState = player.previous_state
	if prev == jump or prev == attack or prev == dash:
		coyote_timer = 0
	elif player.previous_state == crouch:
		coyote_timer = 0
		player.jump_count = 1
	else:
		coyote_timer = coyote_time
	pass	
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	player.gravity_multiplier = 1.0
	buffer_timer = 0
	pass	
	
## --- WHAT HAPPENS WHEN AN INPUT IS PRESSED? --- ##
func handle_input( _event : InputEvent ) -> PlayerState:
	if _event.is_action_pressed( "dash" ) and player.can_dash():
		return dash
	if _event.is_action_pressed( "attack" ):
		if player.ground_slam and Input.is_action_pressed( "down" ):
			return ground_slam
		return attack
	if _event.is_action_pressed( "jump" ):
		if coyote_timer > 0:
			player.jump_count = 0
			return jump
		elif player.jump_count <= player.max_jump_count and player.double_jump == true:
			return jump
		else:
			buffer_timer = jump_buffer_time
	if _event.is_action_pressed( "action" ) and player.can_morph():
		return ball
	return next_state
	
## --- WHAT HAPPENS EACH PROCESS TICK IN THIS STATE? --- ##
func process( _delta : float ) -> PlayerState:
	coyote_timer -= _delta
	buffer_timer -= _delta
	set_jump_frame()
	return next_state
	
## --- WHAT HAPPENS EACH PHYSICS_PROCESS TICK IN THIS STATE? --- ##
func physics_process( _delta : float ) -> PlayerState:
	if player.is_on_floor():
		VisualEffects.land_dust( player.global_position, player.z_index )
		
		var fall_end_pos : Vector2 = player.global_position
		var land_volume : float = remap( absf(fall_start_pos.y - fall_end_pos.y), 0.0, 300.0, 0.5, 1)
		land_audio.play()
		land_audio.volume_linear = land_volume
		
		player.add_debug_indicator( Color.RED )
		
		if buffer_timer > 0:
			player.jump_count = 0
			return jump
		return idle
	player.velocity.x = player.direction.x * player.move_speed	
	return next_state	

func set_jump_frame() -> void:
	var frame : float = remap( player.velocity.y, 0.0, player.max_fall_velocity, 0.5, 1)
	player.animation_player.seek( frame, true )
	pass
