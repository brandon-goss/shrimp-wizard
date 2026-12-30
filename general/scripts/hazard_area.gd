@icon( "res://general/icons/hazard_area.svg" )
class_name HazardArea extends AttackArea

func _ready() -> void:
	super()
	visible = true
	#monitorable = false
	monitoring = true # true	
	pass
