extends Area2D

class_name GameItem

const rarities : Array = [ "Component", "Common", "Uncommon", "Rare", "Niche", "Artifact", "Celestial" ]
const itemClasses : Array = [ "Armor", "Consumable", "Weapon" ]
const damageTypes : Array = [ "Blunt", "Piercing", "Slashing", "Energy" ]
const itemActs : Array = [ "protect you from", "give you", "inflict" ]

enum Rarities { Component=0, Common=1, Uncommon=2, Rare=3, Niche=4, Artifact=5, Celestial=6 }
enum ItemClass { Armor=0, Consumable=1, Weapon=2 }
enum DamageTypes { Blunt=0, Piercing=1, Slashing=2, Energy=3 }

@export var ItemName : String = "Item Name"
@export var ItemDescription : String = "Item Description"
@export var ItemRarity : Rarities
@export var ItemType : ItemClass
@export var DamageType : DamageTypes
@export var DamageValue : float = 10.0
@export var Durability : float = 10.0

var despawnTime : float = 5.0
var despawnTimer : Timer

func GenerateName() -> String:
	var s : String = ""
	s = rarities[ItemRarity] + " " + itemClasses[ItemType] + " of " + damageTypes[DamageType]
	print_debug( s )
	return s

func GenerateDescription() -> String:
	var s : String = "This {ITEMNAME} will {ACT} {DAMAGEVALUE} points of {DAMAGETYPE} and has {DURABILITY} durability left."
	match ItemType:
		ItemClass.Armor:
			s = s.format( { "ACT":itemActs[0] } )
		ItemClass.Consumable:
			s = s.format( { "ACT":itemActs[1] } )
		ItemClass.Weapon:
			s = s.format( { "ACT":itemActs[2] } )
	s = s.format({"ITEMNAME":ItemName, "DAMAGEVALUE":DamageValue, "DAMAGETYPE":damageTypes[DamageType], "DURABILITY":Durability })
	print_debug(s)
	return s

func RollStats() -> void:
	var r : int = randi_range( 0, Rarities.size() - 1 )
	var it : int = randi_range( 0, ItemClass.size() - 1 )
	var dt : int = randi_range( 0, DamageTypes.size() - 1 )
	ItemRarity = Rarities[ rarities[r] ]
	ItemType = ItemClass[ itemClasses[it] ]
	DamageType = DamageTypes[ damageTypes[dt] ]
	DamageValue = randf_range( 0.0, 100.0 )
	Durability = randf_range( 0.0, 100.0 )
	ItemName = GenerateName()
	ItemDescription = GenerateDescription()

func UseItem() -> void:
	pass

func OnBodyEntered( body: Node2D ) -> void:
	if body is PlayerCharacter:
		#print_debug( "ding" )
		var player : PlayerCharacter = body as PlayerCharacter
		player.PickupItem( self )
		queue_free()

func InitTimer() -> void:
	despawnTimer = Timer.new()
	despawnTimer.wait_time = despawnTime
	despawnTimer.one_shot = true
	despawnTimer.timeout.connect( func() : queue_free() )
	add_child( despawnTimer )
	despawnTimer.set_owner( self )
	despawnTimer.start()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect( "body_entered", OnBodyEntered )
	InitTimer()
	RollStats()
