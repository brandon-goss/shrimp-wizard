class_name PlayerStateGroundSlam extends PlayerState

const DASH_AUDIO = preload("uid://d4bjf18bcalbv")
const BOOM_AUDIO = preload("uid://tfgg8s5j1xyj")
const BREAK_WOOD_AUDIO = preload("uid://dqoaleour1tyu")
const HIT_WOOD_LARGE = preload("uid://bw125q3uac0hl")
const HIT_WOOD_MEDIUM = preload("uid://b5hi0d6b05kh0")
const HIT_WOOD_SMALL = preload("uid://dlgffikc71tta")


@export var velocity : float = 400.0
@export var effect_delay : float = 0.075

var effect_timer : float = 0

@onready var damage_area: DamageArea = %DamageArea
@onready var ground_slam_attack_area: AttackArea = %GroundSlamAttackArea
@onready var ground_slam_shapecast: ShapeCast2D = $"../../GroundSlamShapecast"


## --- WHAT HAPPENS WHEN THIS STATE IS INITIALIZED? --- ##
func init() -> void:
	pass
	
## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	## -- PLAY ANIMATION -- ##
	player.animation_player.play( "ground_slam" )
	player.sprite.tween_color()
	Audio.play_spatial_sound( DASH_AUDIO, player.global_position )
	damage_area.start_invulnerable()
	ground_slam_attack_area.set_active( true )
	pass	
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	VisualEffects.camera_shake( 6.0 )
	VisualEffects.land_dust( player.global_position )
	VisualEffects.hit_dust( player.global_position )
	Audio.play_spatial_sound( BOOM_AUDIO, player.global_position )
	damage_area.end_invulnerable()	
	ground_slam_attack_area.set_active( false )
	pass	
	
## --- WHAT HAPPENS WHEN AN INPUT IS PRESSED? --- ##
func handle_input( _event : InputEvent ) -> PlayerState:
	return null
	
## --- WHAT HAPPENS EACH PROCESS TICK IN THIS STATE? --- ##
func process( _delta : float ) -> PlayerState:
	## --- COLLISION CHECKING --- ##
	check_collisions( _delta )
	
	## --- PLAY GHOST TRAIL --- ##
	effect_timer -= _delta
	if effect_timer < 0:
		effect_timer = effect_delay
		player.sprite.ghost()
	return null
	
## --- WHAT HAPPENS EACH PHYSICS_PROCESS TICK IN THIS STATE? --- ##
func physics_process( _delta : float ) -> PlayerState:
	player.velocity = Vector2( 0, velocity )
	if player.is_on_floor():
		if not check_collisions( _delta ):
			return idle
	return next_state	
	
func check_collisions( _delta : float ) -> bool:
	ground_slam_shapecast.target_position.y = velocity * _delta + 6 #(adding for position offset)
	ground_slam_shapecast.force_shapecast_update()
	if ground_slam_shapecast.is_colliding():
		for i in ground_slam_shapecast.get_collision_count():
			var c = ground_slam_shapecast.get_collider( i )
			var pos : Vector2 = ground_slam_shapecast.get_collision_point( i )

			VisualEffects.hit_dust( pos )
			VisualEffects.camera_shake( 6.0 )	
			## --- HANDLE BREAKABLE ITEMS VS SLAM BREAKABLE --- ##
			if c.get_parent() is Breakable:
				var b : Breakable = c.get_parent()
				b.queue_free()
				Audio.play_spatial_sound( b.destroy_audio, pos )
				for p in b.destroy_particles:
					VisualEffects.hit_particles( pos, Vector2.DOWN, p )
					
			else:		
				c.queue_free()
				VisualEffects.hit_particles( pos, Vector2.DOWN, HIT_WOOD_LARGE )
				VisualEffects.hit_particles( pos, Vector2.DOWN, HIT_WOOD_MEDIUM )
				VisualEffects.hit_particles( pos, Vector2.UP, HIT_WOOD_SMALL )

				Audio.play_spatial_sound( BREAK_WOOD_AUDIO, pos )

		return true # DID COLLIDE
	return false # DID NOT COLLIDE
