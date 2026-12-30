class_name PauseMenu extends CanvasLayer

#region /// ON READY VARIABLES 
@onready var pause_screen: Control = %PauseScreen
@onready var system_menu_button: Button = %SystemMenuButton
@onready var debug_menu_button: Button = %DebugMenuButton

@onready var system_screen: Control = %SystemScreen
@onready var back_to_map_button: Button = %BackToMapButton
@onready var back_to_title_button: Button = %BackToTitleButton
@onready var music_slider: HSlider = %MusicSlider
@onready var sfx_slider: HSlider = %SFXSlider
@onready var ui_slider: HSlider = %UISlider

@onready var debug_screen: Control = %DebugScreen

@onready var radio_player_debug: CheckButton = %RadioPlayerDebug
@onready var radio_invulnerable: CheckButton = %RadioInvulnerable

@onready var radio_double_jump: CheckButton = %RadioDoubleJump
@onready var radio_dash: CheckButton = %RadioDash
@onready var radio_ground_slam: CheckButton = %RadioGroundSlam
@onready var radio_crawl: CheckButton = %RadioCrawl

#endregion

var player : Player
var player_position : Vector2

func _ready() -> void:
	## --- GRAB PLAYER --- ##
	## --- SHOW PAUSE SCREEN --- ##
	show_pause_menu()
	system_menu_button.pressed.connect( show_system_menu )
	debug_menu_button.pressed.connect( show_debug_menu )
	## --- ADD AUDTO TO BUTTONS --- ##
	Audio.setup_button_audio( self )	
	## --- SETUP OF SYSTEM MENUS --- ##
	setup_system_menu()
	setup_debug_menu()
	var player : Node2D = get_tree().get_first_node_in_group( "Player" ) 
	if player:
		player_position = player.global_position
	pass
	
func _unhandled_input( event: InputEvent ) -> void:
	if event.is_action_pressed( "pause" ):
		get_viewport().set_input_as_handled()
		get_tree().paused = false
		queue_free()
	if pause_screen.visible == true:
		if event.is_action_pressed( "up" ) or event.is_action_pressed( "down" ) or event.is_action_pressed( "left" ) or event.is_action_pressed( "right" ):
			system_menu_button.grab_focus()
	pass
	
	
func show_pause_menu() -> void:
	pause_screen.visible = true
	system_screen.visible = false
	debug_screen.visible = false	
	pass
	
func show_debug_menu() -> void:
	pause_screen.visible = false
	system_screen.visible = false
	debug_screen.visible = true
	pass	
	
func show_system_menu() -> void:
	pause_screen.visible = false
	system_screen.visible = true
	debug_screen.visible = false		
	back_to_map_button.grab_focus()
	pass	
	
func setup_system_menu() -> void:
	## --- SETUP AUDIO SLIDERS --- ##
	music_slider.value = AudioServer.get_bus_volume_linear( 2 )
	sfx_slider.value = AudioServer.get_bus_volume_linear( 3 )
	ui_slider.value = AudioServer.get_bus_volume_linear( 4 )
	
	music_slider.value_changed.connect( _on_music_slider_changed )
	sfx_slider.value_changed.connect( _on_sfx_slider_changed )
	ui_slider.value_changed.connect( _on_ui_slider_changed )
	
	## --- CONNECT TO BUTTONS --- ##
	back_to_map_button.pressed.connect( show_pause_menu )	
	back_to_title_button.pressed.connect( _on_back_to_title_pressed )
	pass
	
func setup_debug_menu() -> void:
	var player : Node2D = get_tree().get_first_node_in_group( "Player" ) 
	radio_player_debug.button_pressed = player.debug_player
	radio_invulnerable.button_pressed = player.player_invulnerable
	radio_double_jump.button_pressed = player.double_jump
	radio_dash.button_pressed = player.dash
	radio_ground_slam.button_pressed = player.ground_slam
	radio_crawl.button_pressed = player.crawl
	
	radio_player_debug.pressed.connect( save_radio_buttons.bind( "debug_player", radio_player_debug ) )
	radio_invulnerable.pressed.connect( save_radio_buttons.bind( "invulnerable", radio_invulnerable ) )
	radio_double_jump.pressed.connect( save_radio_buttons.bind( "double_jump", radio_double_jump ) )
	radio_dash.pressed.connect( save_radio_buttons.bind( "dash", radio_dash ) )	
	radio_ground_slam.pressed.connect( save_radio_buttons.bind( "ground_slam", radio_ground_slam ) )	
	radio_crawl.pressed.connect( save_radio_buttons.bind( "crawl", radio_crawl ) )		
	pass
	
func save_radio_buttons(ability : String, button : CheckButton ) -> void:
	var player : Node2D = get_tree().get_first_node_in_group( "Player" ) 
	var button_pressed : bool = button.button_pressed
	print(ability, " - ", button_pressed)	
		
	match ability:
		"debug_player":
			player.debug_player = button_pressed
		"invulnerable":
			player.player_invulnerable = button_pressed
		"double_jump":
			player.double_jump = button_pressed
		"dash":
			player.dash = button_pressed
		"ground_slam":
			player.ground_slam = button_pressed
		"crawl":
			player.crawl = button_pressed
		_:
			print("Invalid Ability: ", ability )

	pass
	
func _on_back_to_title_pressed() -> void:
	SceneManager.transition_scene( "res://titlescreen/title_screen.tscn", "", Vector2.ZERO, "up")
	get_tree().paused = false
	## --- FREE PLAYER --- ##
	Messages.back_to_title_screen.emit()
	queue_free()	
	pass

func _on_music_slider_changed( v : float ) -> void:
	AudioServer.set_bus_volume_linear( 2, v )
	## --- SAVE TO CONFIGURATION SETTINGS --- ##
	SaveManager.save_configuration()
	pass
	
func _on_sfx_slider_changed( v : float ) -> void:
	AudioServer.set_bus_volume_linear( 3, v )
	Audio.play_spatial_sound( Audio.ui_focus_audio, player_position )
	## --- SAVE TO CONFIGURATION SETTINGS --- ##
	SaveManager.save_configuration()
	pass	
	
func _on_ui_slider_changed( v : float ) -> void:
	AudioServer.set_bus_volume_linear( 4, v )
	Audio.ui_focus_change()
	## --- SAVE TO CONFIGURATION SETTINGS --- ##
	SaveManager.save_configuration()
	pass		
