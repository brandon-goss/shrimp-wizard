class_name PlayerStateTakeDamage extends PlayerState

@export var move_speed : float = 100.0
@export var invulnerable_duration : float = 0.5
var time : float = 0.0
var dir : float = 1.0

const HURT_AUDIO = preload("uid://b8xhtt6bsdfev")

@onready var damage_area: DamageArea = %DamageArea

## --- WHAT HAPPENS WHEN THIS STATE IS INITIALIZED? --- ##
func init() -> void:
	damage_area.damage_taken.connect( _on_damage_taken )
	pass
	
## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	## -- PLAY ANIMATION -- ##
	player.animation_player.play( "take_damage" )
	## --- SET TIMER --- ##
	time = player.animation_player.current_animation_length
	## --- MAKE INVULNRABLE --- ##
	damage_area.make_invulnerable( invulnerable_duration )
	## --- PLAY AUDIO --- ##
	Audio.play_spatial_sound( HURT_AUDIO, player.global_position )
	
	VisualEffects.camera_shake()
	pass	
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	pass	
	
## --- WHAT HAPPENS WHEN AN INPUT IS PRESSED? --- ##
func handle_input( _event : InputEvent ) -> PlayerState:
	return null
	
## --- WHAT HAPPENS EACH PROCESS TICK IN THIS STATE? --- ##a
func process( _delta : float ) -> PlayerState:
	time -= _delta
	if time <= 0:
		if player.hp <= 0:
			return death
		return idle
	return null
	
## --- WHAT HAPPENS EACH PHYSICS_PROCESS TICK IN THIS STATE? --- ##
func physics_process( _delta : float ) -> PlayerState:
	player.velocity.x = move_speed * dir
	return null	

func _on_damage_taken( attack_area : AttackArea ) -> void:
	if player.current_state == death:
		return
	player.change_state( self )
	if attack_area.global_position.x < player.global_position.x:
		dir = 1.0
	else:
		dir = -1.0
	pass
