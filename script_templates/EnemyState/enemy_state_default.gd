#class_name ESName
extends EnemyState
# meta-name: EnemyState
# meta-description: Boilerplate Template for Enemy State Script
# meta-deafult: true

# EnemyState class will inherit the following variables:
# @export var animation_name : String = "idle"
# @export var specific_lr_animations : bool = false
# var state_machine : EnemyStateMachine
# var enemy : Enemy
# var blackboard : Blackboard

## --- WHAT HAPPENS WHEN WE ENTER THIS STATE? --- ##
func enter() -> void:
	pass	
	
## --- WHAT HAPPENS WHEN IF THE STATE IS CALLED AGAIN? --- ##
func re_enter() -> void:
	pass		
	
## --- WHAT HAPPENS WHEN WE EXIT THIS STATE? --- ##
func exit() -> void:
	pass	
	
## --- WHAT PHYSICS DO WE NEED TO INFLUINCE WHILE IN THIS STATE? --- ##
func physics_update( _delta : float ) -> void:
	pass		
