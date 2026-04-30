extends Node3D

class_name GameLoot

const InventoryLabels : Array = [ "Head", "Chest", "Back", "Arms", "Left-Hand", "Right-Hand", "Belt", "Legs", "Left-Foot", "Right-Foot" ]
const RarityLabel : Array = [ "Component", "Common", "Uncommon", "Rare", "Niche", "Artifact", "Celestial" ]
const LootClassLabel : Array = [ "Armor", "Consumable", "Weapon", "Inventory" ]
const DamageTypeLabel : Array = [ "Blunt", "Piercing", "Slashing", "Energy" ]

enum InventorySlot { Head=0, Chest=1, Back=2, Arms=3, LeftHand=4, RightHand=5, Belt=6, Legs=7, LeftFoot=9, RightFoot=10 }
enum Rarities { Component=0, Common=1, Uncommon=2, Rare=3, Niche=4, Artifact=5, Celestial=6 }
enum LootClass { Armor=0, Consumable=1, Weapon=2, Inventory=3 }
enum DamageTypes { Blunt=0, Piercing=1, Slashing=2, Energy=3 }

const InventorySizeMinimum : int = 1
const InventorySizeMaximum : int = 81

@export var Icon : Image = null
@export var Name : String = "Game Item"
@export var Description : String = "Item Description"
@export var Rarity : Rarities
@export var Classification : LootClass
@export var CharacterSlot : InventorySlot
@export var DamageType : DamageTypes
@export var DamageValue : float = 0.0
@export var Durability : float = 0.0
@export var ContainerSize : int = 0
@export var ContainedItems : Array = [ 0 ]

func GenerateName() -> String:
	var s : String = "{RARITY} {CLASS} of {DAMAGETYPE}".format( {
		"RARITY":RarityLabel[ Rarity ],
		"CLASS":LootClassLabel[ Classification ],
		"DAMAGETYPE":DamageTypeLabel[ DamageType ]
		} )
	return s

func GenerateDescription() -> String:
	var s : String = ""
	match Classification:
		LootClass.Armor:
			s = "Protects the wearers {INVENTORYSLOT} from {DAMAGEVAL} of {DAMAGETYPE} damage".format( {
				"INVENTORYSLOT":InventoryLabels[ CharacterSlot ] ,
				"DAMAGEVAL":DamageValue ,
				"DAMAGETYPE":DamageTypeLabel[ DamageType ]
				} )
		LootClass.Consumable:
			s = "Provides the user with {DAMAGEVAL} Energy".format( {
				"DAMAGEVAL":Durability
			} )
		LootClass.Weapon:
			s = "Deals {DAMAGEVAL} {DAMAGETYPE} damage on hit".format( {
				"DAMAGEVAL":DamageValue ,
				"DAMAGETYPE":DamageTypeLabel[ DamageType ]
			} )
		LootClass.Inventory:
			s = "A container that can hold {SIZE} items".format( {
				"SIZE":ContainerSize
			})
	return s

func RollStats() -> void:
	Rarity = randi_range(0, Rarities.size() - 1 ) as Rarities
	DamageType = randi_range(0, DamageTypes.size() - 1 ) as DamageTypes
	DamageValue = randf_range( 0.0 , 100.0 )
	Durability = randf_range( 0.0 , 100.0 )

func Randomize() -> void :
	Classification = randi_range(0, LootClass.size() - 1 ) as LootClass
	ContainerSize = 0
	RollStats()
	match Classification:
		LootClass.Inventory :
			ContainerSize = randi_range( InventorySizeMinimum, InventorySizeMaximum )
			ContainedItems.clear()
			ContainedItems = [ ContainerSize ]
			CharacterSlot = InventorySlot.Back
		LootClass.Armor :
			CharacterSlot = randi_range( 0 , InventoryLabels.size() - 1 ) as InventorySlot
		LootClass.Weapon :
			CharacterSlot = InventorySlot.LeftHand
		LootClass.Consumable :
			CharacterSlot = InventorySlot.RightHand
			DamageType = DamageTypes.Energy
	Name = GenerateName()
	Description = GenerateDescription()

#	Change item into the given classification
func ReRoll( itemClass:LootClass , charSlot:InventorySlot ) -> void:
	CharacterSlot = charSlot
	ContainerSize = 0
	RollStats()
	match itemClass:
		LootClass.Armor:
			Classification = LootClass.Armor
		LootClass.Consumable:
			Classification = LootClass.Consumable
			DamageType = DamageTypes.Energy
		LootClass.Inventory:
			ContainerSize = randi_range( InventorySizeMinimum, InventorySizeMaximum )
			ContainedItems.clear()
			ContainedItems = [ ContainerSize ]
			Classification = LootClass.Inventory
		LootClass.Weapon:
			Classification = LootClass.Weapon
	Name = GenerateName()
	Description = GenerateDescription()

func AddItem( item:GameLoot, charSlot:InventorySlot ) -> bool :
	# check if charSlot is container
	match Classification:
		LootClass.Inventory:
			# check for available space in container
			if ContainedItems.size() < ContainerSize:
#				append item data
				ContainedItems.append( item )
				if ContainedItems.size() < ContainerSize-1:
					print_debug("give me more")
				else:
					print_debug("i can take it")
				return true
			else:
				print_debug("no more, please")
	print_debug("not an entrance")
	return false

func _to_string():
	var s : String = "{NAME} : {DESC} : ".format( {
		"NAME":Name,
		"DESC":Description
	} )
	return s

#	area is the GameLoot object's Area3D which has the data attached to it
func _on_area_entered( area ):
	PlayerData.SetItem( CharacterSlot , area )

func _init():
	Randomize()
