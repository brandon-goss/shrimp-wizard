class_name ESWalk
extends EnemyState

# EnemyState class will inherit the following variables:
# @export var animation_name : String = "idle"
# @export var specific_lr_animations : bool = false
# var state_machine : EnemyStateMachine
# var enemy : Enemy
# var blackboard : Blackboard

@export var walk_speed : float = 50



## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	await get_tree().process_frame
	var anim : String = animation_name if animation_name else "walk"
	if specific_lr_animations == true:
		anim = anim + "_" + blackboard.dir_to_string()
	enemy.play_animation( anim )
	pass	
	
## --- WHAT HAPPENS WHEN IF THE STATE IS CALLED AGAIN? --- ##
func re_enter() -> void:
	pass		
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	pass	
	
## --- WHAT PHYSICS DO WE NEED TO INFLUINCE WHILE IN THIS STATE? --- ##
func physics_update( _delta : float ) -> void:
	if enemy.is_on_wall():
		enemy.change_direction( -blackboard.dir )
		if specific_lr_animations == true:
			var anim : String = animation_name if animation_name else "walk"
			anim = anim + "_" + blackboard.dir_to_string()
			enemy.play_animation( anim )
	enemy.velocity.x = walk_speed * blackboard.dir
	pass		
