extends Node

const InventoryLabels : Array = [ "Head", "Chest", "Back", "Arms", "Left-Hand", "Right-Hand", "Belt", "Legs", "Left-Foot", "Right-Foot" ]
enum InventorySlots { Head=0, Chest=1, Back=2, Arms=3, LeftHand=4, RightHand=5, Belt=6, Legs=7, LeftFoot=9, RightFoot=10 }

@export var PlayerCharacter : Node3D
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
@export var QuestJournal : Array = []
@export var SelectedQuest : int = -1

func SetPlayer( instance:Node3D ) -> void:
	PlayerCharacter = instance

func SetItem( slot:int, loot:GameLoot ) -> void:
	Inventory[ InventoryLabels[ slot ] ] = loot

func _ready():
#	set items in character inventory to armor items
	for slot in Inventory:
#		print_debug(slot)
		var gl := GameLoot.new()
		gl.ReRoll( gl.LootClass.Armor , InventoryLabels.find( slot ) )
#		print_debug( gl.to_string() )
