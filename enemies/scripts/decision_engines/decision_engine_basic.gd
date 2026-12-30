class_name DecisionEngineNameBasic
extends DecisionEngine

# INCLUDE IN DecisionEngine:
# var enemy : Enemy
# var current_state : EnemyState
# var blackboard : Blackboard

@onready var es_walk: ESWalk = %ESWalk
@onready var es_stun: ESStun = %ESStun
@onready var es_death: ESDeath = %ESDeath


func _ready() -> void:
	await super() # MAINTAINS IMPORTANT SETUP CODE & TIMING
	# IMPLIMENT YOUR OWN SCRIPT HERE #
	pass
	
	
## --- ALL THE CONDITIONS FOR MAKING DECISIONS GO INTO THIS FUNCTION --- ##
func decide() -> EnemyState:
	# Example Decisions
	if blackboard.damage_source:
		if blackboard.health <= 0:
			return es_death
		else:
			return es_stun
			
	if current_state is ESDeath or not blackboard.can_decide:
		return null
		
	#if blackboard.target:
		#if blackboard.distance_to_target < 40:
			#return attack_state?
		#return chase_state?
		
	return es_walk # DEFAULT STATE
