class_name Player extends CharacterBody2D

const DEBUG_JUMP_INDICATOR = preload("uid://dh5pa7t4i1061")

#region /// SIGNALS
signal damage_taken
#endregion

#region /// ON READY VARIABLES
@onready var sprite: PlayerSprite = $Sprite2D
@onready var attack_sprite: Sprite2D = %AttackSprite2D
@onready var collision_stand: CollisionShape2D = $CollisionStand
@onready var collision_crouch: CollisionShape2D = $CollisionCrouch
@onready var da_stand: CollisionShape2D = $DamageArea/DAStand
@onready var da_crouch: CollisionShape2D = $DamageArea/DACrouch
@onready var one_way_platform_shapecast: ShapeCast2D = $OneWayPlatformShapecast
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var attack_area: AttackArea = %AttackArea
@onready var damage_area: DamageArea = %DamageArea
#endregion

#region /// EXPORT VARIABLES
@export_category( "Game Variables" )
@export var debug_player : bool = false
@export var player_invulnerable : bool = false :
	set( value ):
		player_invulnerable = value
		damage_area.monitorable = !value
		damage_area.monitoring = !value

@export_category( "Player Export Variables" )
@export var move_speed : float = 150.00
@export var max_fall_velocity : float = 600.00
#endregion

#region /// STATE MACHINE VARIABLES
var states : Array[ PlayerState ]
var current_state : PlayerState : 
	get : return states.front()
var previous_state : PlayerState : 
	get : return states[ 1 ]
#endregion

#region /// PLAYER STATS
var hp : float = 20 :
	set( value ):
		hp = clampf( value, 0, max_hp )
		Messages.player_health_changed.emit( hp, max_hp )
var max_hp : float = 20 :
	set( value ):
		max_hp = value
		hp = max_hp ## HEALS THE PLAYER WHEN MAX HP CHANGED
		Messages.player_health_changed.emit( hp, max_hp )
var dash : bool = false
var dash_count : int = 0
@export var max_dash_count : int = 1
var double_jump : bool = false
var jump_count : int = 0
@export var max_jump_count : int = 1
var ground_slam : bool = false
var crawl : bool = false
var can_interact : bool = false
#endregion

#region /// STANDARD VARIABLES
var direction : Vector2 = Vector2.ZERO
var gravity : float = 980
var gravity_multiplier : float = 1.0
#endregion

func _ready() -> void:
	if get_tree().get_first_node_in_group( "Player" ) != self:
		self.queue_free()
	## --- INITIALIZE STATES --- #
	initialize_states()
	self.call_deferred( "reparent", get_tree().root )
	Messages.player_healed.connect( _on_player_healed )
	Messages.back_to_title_screen.connect( queue_free )
	Messages.input_hint_changed.connect( _on_input_hint_changed )
	PlayerHud.update_health_bar( hp, max_hp )
	damage_area.damage_taken.connect( _on_damage_taken )
	hp = max_hp
	pass
	
func _unhandled_input( event: InputEvent ) -> void:
	if event.is_action_released( "jump" ) and velocity.y < 0:
		velocity.y *= 0.5
	if event.is_action_pressed( "action" ):
		Messages.player_interacted.emit( self )
	elif event.is_action_pressed( "pause" ):
		get_tree().paused = true
		var pause_menu : PauseMenu = load( "res://pause_menu/pause_menu.tscn" ).instantiate()
		add_child( pause_menu )
		return
		
	## --- CODE FOR TESTING HP CHANGES --- ##
	if OS.is_debug_build():	
		if event is InputEventKey and event.pressed:
			if event.keycode == KEY_MINUS:
				if Input.is_key_pressed( KEY_SHIFT ):
					var tmp_max_hp = max_hp - 10
					max_hp = clampf( tmp_max_hp, 0, 999)
				else:
					hp -= 2
			elif event.keycode == KEY_EQUAL:
				if Input.is_key_pressed( KEY_SHIFT ):
					max_hp += 10
				else:
					hp += 2
	## --- END OF - CODE FOR TESTING HP CHANGES --- ##		
		
	change_state( current_state.handle_input( event ) )
	pass	
	
	
func _process( _delta: float ) -> void:
	update_direction()
	change_state( current_state.process( _delta) )
	pass

func _physics_process( _delta: float ) -> void:
	velocity.y += gravity * _delta * gravity_multiplier
	velocity.y = clampf( velocity.y, -1000, max_fall_velocity )
	move_and_slide()	
	change_state( current_state.physics_process( _delta) )	
	pass

func initialize_states() -> void:
	states = []
	## -- GATHER ALL OF THE STATES -- ##
	for c in $States.get_children():
		if c is PlayerState:
			states.append( c )
			c.player = self
		pass
		
	if states.size() == 0:
		return
	
	## -- INITIALIZE ALL STATES -- ##
	for state in states:
		state.init()
		
	## -- SET FIRST STATE -- ##
	change_state( current_state )
	current_state.enter()
	if debug_player == true:
		$Label.visible = true
		$Label.text = current_state.name
	else:
		$Label.visible = false
	pass
	
func change_state( new_state : PlayerState ) -> void:
	if new_state == null:
		return
	elif new_state == current_state:
		return
		
	if current_state:
		current_state.exit()
		
	states.push_front( new_state )	
	current_state.enter()
	states.resize( 3 )
	if debug_player == true:
		$Label.visible = true
		$Label.text = current_state.name
	else:
		$Label.visible = false		
	pass	

func update_direction() -> void:
	var prev_direction : Vector2 = direction
	var x_axis = Input.get_axis( "left", "right" )
	var y_axis = Input.get_axis( "up", "down" )	
	direction = Vector2( x_axis, y_axis )
	
	if prev_direction.x != direction.x:
		attack_area.flip( direction.x )
		if direction.x < 0: # FACING LEFT
			sprite.flip_h = true
			attack_sprite.flip_h = true
			attack_sprite.position.x = -15
		elif direction.x > 0: # FACING RIGHT
			sprite.flip_h = false
			attack_sprite.flip_h = false	
			attack_sprite.position.x = 15			
	pass
	
	
func add_debug_indicator( color : Color = Color.RED ) -> void:
	if debug_player == true:
		$Label.visible = true

		var d : Node2D = DEBUG_JUMP_INDICATOR.instantiate()
		get_tree().root.add_child( d )
		d.global_position = global_position
		d.modulate = color
		
		await get_tree().create_timer( 3.0 ).timeout
		d.queue_free()
	else:
		$Label.visible = false				
	pass

func _on_player_healed( amount : float ) -> void:
	hp += amount
	## --- POTENTIAL AUDIO/VISUAL EFFECT --- ##
	pass

func _on_damage_taken( a : AttackArea ) -> void:
	if current_state == PlayerStateDeath:
		return
	## --- REDUCE HP --- ##
	hp -= a.damage
	damage_taken.emit()
	pass
	
func _on_input_hint_changed( prompt_name : String ) -> void:
	if prompt_name == "interact":
		can_interact = true
	else:
		can_interact = false
	
func can_dash() -> bool:
	if dash == false or dash_count > max_dash_count:
		return false
	return true

func can_morph() -> bool:
	if crawl == false or can_interact == true:
		return false
	return true
