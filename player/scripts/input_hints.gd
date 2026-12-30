@icon( "res://general/icons/input_hints.svg" )
class_name InputHintsT extends Node2D

@onready var button_bg: Sprite2D = $ButtonBG
@onready var button_label: Sprite2D = $ButtonLabel
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer

@export var default_button_label_color : Color = Color(0.0, 0.0, 0.0, 1.0)

var input_check : bool = true

var button_label_pos : Rect2
var button_label_color : Rect2

#region /// BUTTON CONFIGURATION
const BUTTON_CONFIG : Dictionary = {
	"button_pressed" : {
		"button_ps_x"			: { "button_label_pos" = Rect2( 0.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.396, 0.459, 0.765, 1.0) },
		"button_ps_triangle"	: { "button_label_pos" = Rect2( 22.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.459, 0.765, 0.396, 1.0) },
		"button_ps_square" 		: { "button_label_pos" = Rect2( 44.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.98, 0.808, 0.835, 1.0) },
		"button_ps_circle" 		: { "button_label_pos" = Rect2( 66.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.765, 0.396, 0.396, 1.0) },

		"button_xb_a"			: { "button_label_pos" = Rect2( 88.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.459, 0.765, 0.396, 1.0) },
		"button_xb_b"			: { "button_label_pos" = Rect2( 110.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.765, 0.396, 0.396, 1.0) },
		"button_xb_y"			: { "button_label_pos" = Rect2( 132.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.706, 0.765, 0.396, 1.0) },
		"button_xb_x"			: { "button_label_pos" = Rect2( 154.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.396, 0.459, 0.765, 1.0) },

		"button_switch_a"			: { "button_label_pos" = Rect2( 88.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"button_switch_b"			: { "button_label_pos" = Rect2( 110.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"button_switch_y"			: { "button_label_pos" = Rect2( 132.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"button_switch_x"			: { "button_label_pos" = Rect2( 154.0, 44.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) }		
	},
	"key_pressed" : {
		"key_a"					: { "button_label_pos" = Rect2( 0.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_b"					: { "button_label_pos" = Rect2( 22.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_c"					: { "button_label_pos" = Rect2( 44.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_d"					: { "button_label_pos" = Rect2( 66.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_e"					: { "button_label_pos" = Rect2( 88.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_f"					: { "button_label_pos" = Rect2( 110.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_g"					: { "button_label_pos" = Rect2( 132.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_h"					: { "button_label_pos" = Rect2( 154.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_i"					: { "button_label_pos" = Rect2( 176.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_j"					: { "button_label_pos" = Rect2( 198.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_k"					: { "button_label_pos" = Rect2( 220.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_l"					: { "button_label_pos" = Rect2( 242.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_m"					: { "button_label_pos" = Rect2( 264.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_n"					: { "button_label_pos" = Rect2( 286.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_o"					: { "button_label_pos" = Rect2( 308.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_p"					: { "button_label_pos" = Rect2( 330.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_q"					: { "button_label_pos" = Rect2( 352.0, 132.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },

		"key_r"					: { "button_label_pos" = Rect2( 0.0, 154.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_s"					: { "button_label_pos" = Rect2( 22.0, 154.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_t"					: { "button_label_pos" = Rect2( 44.0, 154.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_u"					: { "button_label_pos" = Rect2( 66.0, 154.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_v"					: { "button_label_pos" = Rect2( 88.0, 154.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_w"					: { "button_label_pos" = Rect2( 110.0, 154.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_x"					: { "button_label_pos" = Rect2( 132.0, 154.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_y"					: { "button_label_pos" = Rect2( 154.0, 154.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_z"					: { "button_label_pos" = Rect2( 176.0, 154.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },

		"key_1"					: { "button_label_pos" = Rect2( 0.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_2"					: { "button_label_pos" = Rect2( 22.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_3"					: { "button_label_pos" = Rect2( 44.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_4"					: { "button_label_pos" = Rect2( 66.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_5"					: { "button_label_pos" = Rect2( 88.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_6"					: { "button_label_pos" = Rect2( 110.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_7"					: { "button_label_pos" = Rect2( 132.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_8"					: { "button_label_pos" = Rect2( 154.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_9"					: { "button_label_pos" = Rect2( 176.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_0"					: { "button_label_pos" = Rect2( 198.0, 176.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },

		"key_up"				: { "button_label_pos" = Rect2( 0.0, 198.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_right" 			: { "button_label_pos" = Rect2( 0.0, 198.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_down"				: { "button_label_pos" = Rect2( 0.0, 198.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) },
		"key_left"				: { "button_label_pos" = Rect2( 0.0, 198.0, 22.0, 22.0),  "button_label_color" = Color(0.0, 0.0, 0.0, 1.0) }
	},
	"animation" : {
		0 : "dpad_up",
		1 : "dpad_right",
		2 : "dpad_down",
		3 : "dpad_left",
		4 : "dpad_side",
		5 : "button_select_xbox",
		6 : "button_start_xbox",
		7 : "button_select_ps",
		8 : "button_start_ps",
		9 : "button_select_switch",
		10 : "button_start_switch",
		11 : "button_shoulder_l1",
		12 : "button_shoulder_l2",
		13 : "button_shoulder_r1",
		14 : "button_shoulder_r2",
		15 : "key_pressed_esc",
		16 : "key_pressed_ctrl",
		17 : "key_pressed_alt",
		18 : "key_pressed_enter",
		19 : "key_pressed_shift",
		20 : "key_pressed_shift_l",
		21 : "key_pressed_shift_r",
		22 : "key_pressed_backspace",
		23 : "key_pressed_space",
	}
}
#endregion


const HINT_MAP : Dictionary = {
	"keyboard" : {
		"pause" : { "group" : "animation", "button" : 15 },  # ESCAPE KEY
		"interact" : 0,
		"attack" : 0,	
		"jump" : { "group" : "animation", "button" : 23 }, # SPACEBAR	
		"dodge" : 0,
		"up" : { "group" : "key_pressed", "button" : "key_w" },					
	},
	"xbox" : {
		"pause" : { "group" : "animation", "button" : 6 }, 
		"interact" : 0,
		"attack" : 0,	
		"jump" : { "group" : "button_pressed", "button" : "button_xb_a" },  # SPACEBAR	
		"dodge" : 0,
		"up" : { "group" : "animation", "button" : 0 },					
	}}

var controller_type : String = "keyboard"

func _ready() -> void:
	visible = false
	Messages.input_hint_changed.connect( _on_hint_changed )
	timer.timeout.connect( _on_idle_timer )
	pass

func _input( event: InputEvent ) -> void:
	if event is InputEventMouseButton or event is InputEventKey or event is InputEventJoypadButton:
		timer.start()
		
		if event is InputEventMouseButton or event is InputEventKey:
			controller_type = "keyboard"
		elif event is InputEventJoypadButton:
			get_controller_type( event.device )
			
		set_process_input( false )
		input_check = false
	pass

func get_controller_type( device_id : int ) -> void:
	var n : String = Input.get_joy_name( device_id ).to_lower()
	
	if "xbox" in n or "xinput" in n :
		controller_type = "xbox"
	elif "playstation" in n or "ps" in n or "dualsense" in n:
		controller_type = "playstation"
	elif "nintendo" in n or "switch" in n:
		#controller_type = "nintendo"	
		controller_type = "xbox"
	else:
		controller_type = "unknown"
		
	#set_process_input( false )
	pass

func _on_hint_changed( hint : String ) -> void:
	if hint == "":
		visible = false
	else:
		
		## --- UPDATE ICON/SPRITE --- ##
		var hint_button = HINT_MAP[ controller_type ].get( hint, 0 )
		var button_group = hint_button.get("group")	
		var button_key_info = hint_button.get("button")
		
		if button_group == "animation":
			animation_player.play(  BUTTON_CONFIG[ button_group ][ button_key_info ] )
		elif button_group == "button_pressed" or button_group == "key_pressed":
			if BUTTON_CONFIG[ button_group ][ button_key_info ].has( "button_label_color" ):
				button_label.modulate = BUTTON_CONFIG[ button_group ][ button_key_info ][ "button_label_color" ]
			else:
				button_label.modulate = default_button_label_color
				
			button_label.region_rect = BUTTON_CONFIG[ button_group ][ button_key_info ][ "button_label_pos" ]	
			
			animation_player.play(  button_group )
		
		

		var hint_type = type_string(typeof(hint_button)).to_lower()
		
		if hint_type == "string":
			animation_player.play( hint_button )
		elif hint_type == "dictionary":
			var animation_bg = hint_button.find_key(0)
			#print(animation_bg)
			
		visible = true
		#print(hint_button, " | " , button_group , " | ", button_key_info)
		#sprite_2d.frame = HINT_MAP[ controller_type ].get( hint, 0 )
	pass
	
func _on_idle_timer() -> void:
	input_check = true
	set_process_input( true )
	pass
