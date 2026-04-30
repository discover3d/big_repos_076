extends CharacterBody2D

class_name PlayerCharacter

const MOVE_SPEED : float = 10.0

@export var SpeedMultiplier : float = 1.0
@export var ProjectileItem : PackedScene
@onready var ProjectileSpawnPoint : Marker2D

var movement : Vector2 = Vector2.ZERO
var Inventory : Dictionary = {}

func _ready():
	ProjectileSpawnPoint = $ProjectileSpawnPoint
	Inventory.clear()

func _physics_process(_delta: float) -> void:
	Move()
	look_at(get_global_mouse_position())
	if Input.is_action_just_pressed( "Attack" ): Shoot()
	if Input.is_action_just_released( "Interact" ): print_debug( "Interact" )

func Shoot() -> void:
	#print_debug( "pew" )
	var inst : Projectile = ProjectileItem.instantiate()
	inst.spawn_parent = self
	owner.add_child( inst )
	inst.set_owner( get_parent() )
	inst.transform = ProjectileSpawnPoint.global_transform

func Move() -> void:
	if Input.is_action_pressed( "MoveUp" ): movement.y -= 1.0
	if Input.is_action_pressed( "MoveDown" ): movement.y += 1.0
	if Input.is_action_pressed( "MoveLeft" ): movement.x -= 1.0
	if Input.is_action_pressed( "MoveRight" ): movement.x += 1.0
	velocity = movement * ( MOVE_SPEED * SpeedMultiplier )
	move_and_slide()

func PickupItem( item : GameItem ) -> void:
	# Check for item not in inventory, then add it.
	if !Inventory.has(item) : Inventory[ item ] = item
	print_debug( "Inventory has {COUNT} GameItems".format( { "COUNT":Inventory.size() } ) )
