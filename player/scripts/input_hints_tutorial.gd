@icon( "res://general/icons/input_hints.svg" )
class_name InputHints extends Node2D

const HINT_MAP : Dictionary = {
	"keyboard" : {
		"interact" : 12,
		"attack" : 10,	
		"jump" : 9,	
		"dodge" : 0,
		"up" : 4,					
	},
	"playstation" : {
		"interact" : 0,
		"attack" : 2,	
		"jump" : 1,	
		"dodge" : 3,
		"up" : 4,					
	},	
	"xbox" : {
		"interact" : 8,
		"attack" : 7,	
		"jump" : 5,	
		"dodge" : 6,
		"up" : 4,					
	},		
}

var controller_type : String = "keyboard"
var input_check : bool = true

@onready var sprite_2d: Sprite2D = $Sprite2D




func _ready() -> void:
	visible = false
	Messages.input_hint_changed.connect( _on_hint_changed )
	pass
	
func _process( _delta: float) -> void:
	
	pass
	
func _input( event: InputEvent ) -> void:
	if input_check == true:
		set_process_input( true )
		
	if event is InputEventMouseButton or event is InputEventKey:
		controller_type = "keyboard"
		
	elif event is InputEventJoypadButton:
		get_controller_type( event.device )
		
	set_process_input( false )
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
		
	#print(n, " - ", controller_type)
	#set_process_input( false )
	pass

func _on_hint_changed( hint : String ) -> void:
	return
	if hint == "":
		visible = false
	else:
		visible = true
		## --- UPDATE ICON/SPRITE --- ##
		sprite_2d.frame = HINT_MAP[ controller_type ].get( hint, 0 )
	pass
