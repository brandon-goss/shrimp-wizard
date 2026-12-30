## --- VisualEffects --- ##
extends Node


const DUST_EFFECT = preload("uid://f58fbjw0dbti")
const HIT_PARTICLES = preload("uid://ckn5ne7dv3rwn")

signal camera_shook( strength : float )


## --- CREATE DUST EFFECTS --- ##
func _create_dust_effect( pos : Vector2 ) -> DustEffect:
	## --- CREATE A NEW DUST INSTANCE --- ##
	var dust : DustEffect = DUST_EFFECT.instantiate()
	## --- ADD TO THE SCENE TREE --- ##
	add_child( dust )
	## --- POSITION THE NODE --- ##
	dust.global_position = pos
	## --- RETURN THE NODE --- ##
	return dust

## --- CREATE JUMP DUST --- ##
func jump_dust( pos : Vector2, z : int = 2 ) -> void:
	var dust : DustEffect = _create_dust_effect( pos )
	dust.z_index = z + 1
	dust.start( DustEffect.TYPE.JUMP )
	pass

## --- CREATE LANDING DUST --- ##
func land_dust( pos : Vector2, z : int = 2 ) -> void:
	var dust : DustEffect = _create_dust_effect( pos )
	dust.z_index = z + 1
	dust.start( DustEffect.TYPE.LAND )
	pass

## --- CREATE HIT DUST --- ##
func hit_dust( pos : Vector2, z : int = 2 ) -> void:
	var dust : DustEffect = _create_dust_effect( pos )
	dust.z_index = z + 1
	dust.start( DustEffect.TYPE.HIT )
	pass

func hit_particles( pos : Vector2, dir : Vector2, settings : HitParticleSettings) -> void:
	var p : HitParticles = HIT_PARTICLES.instantiate()
	add_child( p )
	p.global_position = pos
	p.start( dir, settings )
	pass
	
func camera_shake( strength : float = 1.0 ) -> void:
	camera_shook.emit( strength )
	pass	
