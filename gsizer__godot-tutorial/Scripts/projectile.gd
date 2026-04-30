extends Area2D

class_name Projectile

var spawn_parent : Node
var move_speed : float = 100.0
var damage_value : float = 10.0
var time_to_live : float = 1.0

func _physics_process( _delta: float ) -> void:
	position += transform.x * move_speed

func _ready() -> void:
	connect( "body_entered", onBodyEntered )
	handle_time_to_live()

func handle_time_to_live() -> void:
	var ttl_timer : Timer = Timer.new()
	add_child(ttl_timer)
	ttl_timer.set_owner( self )
	ttl_timer.wait_time = time_to_live
	ttl_timer.one_shot = true
	ttl_timer.timeout.connect( func() : queue_free() )
	ttl_timer.start()

func onBodyEntered( body: Node2D ) -> void:
	#print_debug( "plink" )
	if body is PlayerCharacter: return
	if body is NonPlayerCharacter:
		var target : NonPlayerCharacter = body as NonPlayerCharacter
		target.ApplyDamage( damage_value )
	if body is GameItem:
		var target : GameItem = body as GameItem
		print_debug( "Damaged: %" % target.ItemName )
	queue_free()
