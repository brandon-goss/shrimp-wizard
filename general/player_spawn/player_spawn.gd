@icon( "res://general/icons/player_spawn.svg" )
class_name PlayerSpawn extends Node2D

func _ready() -> void:
	visible = false
	await get_tree().process_frame
	
	## --- CHECK TO SEE IF WE ALREADY HAVE A PLAYER --- ##	
	if get_tree().get_first_node_in_group( 'Player' ):
		return
		
	## --- INSTANTIATE A NEW INSTANCE OF OUR PLAYER SCENE --- ##
	var player : Player = load( "res://player/player.tscn" ).instantiate()
	get_tree().root.add_child( player )
	## --- POSITION PLAYER IN THE SCENE --- ##
	player.global_position = self.global_position
	
	
	pass
