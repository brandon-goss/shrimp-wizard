# PlayerHud
extends CanvasLayer

@onready var hp_margin_container: MarginContainer = %HPMarginContainer
@onready var nine_patch_rect: NinePatchRect = $Control/HPMarginContainer/NinePatchRect
@onready var hp_bar: TextureProgressBar = %HPBar
@onready var label : Label = $Control/HPMarginContainer/NinePatchRect/Label

@onready var game_over: Control = %GameOver
@onready var load_button: Button = %LoadButton
@onready var quit_button: Button = %QuitButton

func _ready() -> void:
	## --- CONNECT TO MESSAGE BUS --- ##
	Messages.player_health_changed.connect( update_health_bar )
	game_over.visible = false
	load_button.pressed.connect( _on_load_pressed )
	quit_button.pressed.connect( _on_quit_pressed )	
	pass
	
func update_health_bar( hp : float, max_hp : float ) -> void:
	var value : float = ( hp / max_hp ) * 100
	hp_bar.value = value
	hp_margin_container.size.x = max_hp + 30
	if max_hp >= 30.0:
		label.pivot_offset.x = -5
		pass
	else:
		label.pivot_offset.x = 50
		pass
	#print(nine_patch_rect.size)
	label.text = str(int(hp)) + "/" + str(int(max_hp))
	pass

func show_game_over() -> void:
	load_button.visible = false
	quit_button.visible = false
	
	game_over.modulate.a = 0
	game_over.visible = true
	var tween : Tween = create_tween()
	tween.tween_property( game_over, "modulate", Color.WHITE, 3.0 )
	await tween.finished

	load_button.visible = true
	quit_button.visible = true
	load_button.grab_focus()	
	pass
	
func clear_game_over() -> void:
	load_button.visible = false
	quit_button.visible = false
	await SceneManager.scene_entered
	game_over.visible = false
	var player : Player = get_tree().get_first_node_in_group( "Player" )
	player.queue_free()	
	pass	

func _on_load_pressed() -> void:
	SaveManager.load_game( SaveManager.current_slot )
	## --- CLEAR GAME OVER SCREEN --- ##
	clear_game_over()
	pass
	
func _on_quit_pressed() -> void:
	SceneManager.transition_scene( "res://titlescreen/title_screen.tscn", "", Vector2.ZERO, "up" )
	## --- CLEAR GAME OVER SCREEN --- ##
	clear_game_over()
	pass	
