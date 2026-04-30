extends CharacterBody2D

class_name NonPlayerCharacter

var target : PlayerCharacter
var Health : float = 100.0
var MoveSpeed : float = 100

func _physics_process(_delta: float) -> void:
	if target == null: target = get_tree().get_nodes_in_group( "PLAYER" )[0]
	if target != null:
		velocity = position.direction_to( target.position ) * MoveSpeed
		move_and_slide()
		look_at( target.global_position )

func ApplyDamage( value:float )->void:
	Health = clampf( Health - value, 0.0, 100.0 )
	#print_debug( "ouch" )
	if Health <= 0.0:
		get_parent().HandleNPCDeath()
		#print_debug( "I Die." )
		queue_free()
