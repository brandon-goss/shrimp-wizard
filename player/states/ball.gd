class_name PlayerStateBall extends PlayerState

const MORPH_AUDIO = preload("uid://octvpg5h8nqc")
const MORPH_OUT_AUDIO = preload("uid://sp3a3a5pplc7")
@onready var jump_audio: AudioStreamPlayer2D = %JumpAudio
@onready var land_audio: AudioStreamPlayer2D = %LandAudio

@export var jump_velocity : float = 400
var on_floor : bool = true

## --- RAYCAST REFERENCES --- ##
@onready var ball_ray_up: RayCast2D = %BallRayUp
@onready var ball_ray_down: RayCast2D = %BallRayDown

## --- WHAT HAPPENS WHEN THIS STATE IS INITIALIZED? --- ##
func init() -> void:
	pass
	
## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	## -- PLAY ANIMATION -- ##
	player.animation_player.play( "ball" )
	
	var shape : CapsuleShape2D = player.collision_stand.get_shape() as CapsuleShape2D
	shape.radius = 8.0
	shape.height = 16.0
	
	player.collision_stand.position.y = -9
	player.da_stand.position.y = -9
	
	player.velocity.y -= 100
	Audio.play_spatial_sound( MORPH_AUDIO, player.global_position )
	pass	
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	player.animation_player.speed_scale = 1
	var shape : CapsuleShape2D = player.collision_stand.get_shape() as CapsuleShape2D
	shape.radius = 8.0
	shape.height = 33.0
	
	player.collision_stand.position.y = -16.5
	player.da_stand.position.y = -16.5
	
	player.velocity.y -= 100
	Audio.play_spatial_sound( MORPH_OUT_AUDIO, player.global_position )
	pass	
	
## --- WHAT HAPPENS WHEN AN INPUT IS PRESSED? --- ##
func handle_input( _event : InputEvent ) -> PlayerState:
	if _event.is_action_pressed( "action" ):
		if _can_stand():
			if player.is_on_floor():
				return idle
			return fall
			
	if _event.is_action_pressed( "jump" ):
		if player.is_on_floor():
			if Input.is_action_pressed( "down" ):
				player.one_way_platform_shapecast.force_shapecast_update()
				if player.one_way_platform_shapecast.is_colliding():
					player.position.y += 4
					return null
			player.velocity.y -= jump_velocity
			jump_audio.play()
			VisualEffects.jump_dust( player.global_position )
	return null
	
## --- WHAT HAPPENS EACH PROCESS TICK IN THIS STATE? --- ##
func process( _delta : float ) -> PlayerState:
	if player.direction.x == 0:
		player.animation_player.speed_scale = 0
	else:
		player.animation_player.speed_scale = 1
	return null
	
## --- WHAT HAPPENS EACH PHYSICS_PROCESS TICK IN THIS STATE? --- ##
func physics_process( _delta : float ) -> PlayerState:
	player.velocity.x = player.direction.x * player.move_speed
	
	if on_floor:
		if not player.is_on_floor():
			on_floor = false
	else:
		if player.is_on_floor():
			on_floor = true
			VisualEffects.land_dust( player.global_position )
			land_audio.play()
			
	return next_state	
	
	
func _can_stand() -> bool:
	ball_ray_up.force_raycast_update()
	ball_ray_down.force_raycast_update()
	
	if ball_ray_up.is_colliding() and ball_ray_down.is_colliding():
		return false
	return true
