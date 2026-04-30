extends CharacterBody3D

class_name NPC

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const InventoryLabels : Array = [ "Head", "Chest", "Back", "Arms", "Left-Hand", "Right-Hand", "Belt", "Legs", "Left-Foot", "Right-Foot" ]
enum InventorySlots { Head=0, Chest=1, Back=2, Arms=3, LeftHand=4, RightHand=5, Belt=6, Legs=7, LeftFoot=9, RightFoot=10 }

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

@export var NonPlayerCharacter : Node3D
@export var Energy : float = 100.0
@export var Health : float = 100.0
@export var Inventory : Dictionary = {
	"Head":"",
	"Chest":"",
	"Back":"",
	"Arms":"",
	"Left-Hand":"",
	"Right-Hand":"",
	"Belt":"",
	"Legs":"",
	"Left-Foot":"",
	"Right-Foot":""
}

func SetItem( slot:int, loot:GameLoot ) -> void:
	Inventory[ InventoryLabels[ slot ] ] = loot

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta

#	# Handle Jump.
#	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
#		velocity.y = JUMP_VELOCITY
#
#	# Get the input direction and handle the movement/deceleration.
#	# As good practice, you should replace UI actions with custom gameplay actions.
#	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
#	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
#	if direction:
#		velocity.x = direction.x * SPEED
#		velocity.z = direction.z * SPEED
#	else:
#		velocity.x = move_toward(velocity.x, 0, SPEED)
#		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
