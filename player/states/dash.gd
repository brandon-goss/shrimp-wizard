class_name PlayerStateDash extends PlayerState

const DASH_AUDIO = preload("uid://d4bjf18bcalbv")

@export var duration : float = 0.25
@export var speed : float = 300.0
@export var effect_delay : float = 0.05

var dir : float = 1.0
var time : float = 0.0
var effect_timer : float = 0.0

@onready var damage_area: DamageArea = %DamageArea

## --- WHAT HAPPENS WHEN THIS STATE IS INITIALIZED? --- ##
func init() -> void:
	pass
	
## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	## -- PLAY ANIMATION -- ##	
	player.animation_player.play( "dash" )
	
	time = duration
	effect_timer = 0.0
	
	get_dash_directon()
	
	## -- SET INVULNERABLE --- ##
	damage_area.make_invulnerable( duration )
	Audio.play_spatial_sound( DASH_AUDIO, player.global_position )
	
	player.gravity_multiplier = 0.0
	player.velocity.y = 0
	
	player.dash_count += 1
	
	player.sprite.tween_color( duration )
	pass	
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	player.gravity_multiplier = 1.0
	pass	
	
## --- WHAT HAPPENS WHEN AN INPUT IS PRESSED? --- ##
func handle_input( _event : InputEvent ) -> PlayerState:
	if _event.is_action_pressed( "action" ) and player.can_morph():
		return ball
	return null
	
## --- WHAT HAPPENS EACH PROCESS TICK IN THIS STATE? --- ##
func process( _delta : float ) -> PlayerState:
	time -= _delta
	if time <= 0:
		if player.is_on_floor():
			return idle
		else:
			return fall
			
	## --- PLAY GHOST TRAIL --- ##
	effect_timer -= _delta
	if effect_timer < 0:
		effect_timer = effect_delay
		player.sprite.ghost()
	return null
	
## --- WHAT HAPPENS EACH PHYSICS_PROCESS TICK IN THIS STATE? --- ##
func physics_process( _delta : float ) -> PlayerState:
	player.velocity.x = ( speed * ( time / duration ) + speed ) * dir
	return next_state	
	
func get_dash_directon() -> void:
	dir = 1.0
	if player.sprite.flip_h == true:
		dir = -1.0
	pass
