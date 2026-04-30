extends Node3D

@export var PlayerResource : PackedScene
@export var NPCResource : PackedScene
@export var GameLootResource : PackedScene

var NPCDict : Dictionary = {}
var LootDict : Dictionary = {}

func SpawnGameLoot ( location:Vector3 ) -> GameLoot:
	GameLootResource = load( "res://scene/game_item.tscn" )
	var glInst = GameLootResource.instantiate()
	add_child( glInst )
	glInst.set_owner( self )
	glInst.translate( location )
	return glInst

func SpawnNPC( location:Vector3 ) -> Node3D:
	NPCResource = load( "res://scene/non_player_character.tscn" )
	var npcInst = NPCResource.instiantiate()
	add_child( npcInst )
	npcInst.set_owner( self )
	npcInst.translate( location )
	return npcInst

func SpawnPlayer( location:Vector3 ) -> Node3D:
	PlayerResource = load( "res://scene/player_character.tscn" )
	var playerInst = PlayerResource.instantiate()
	add_child( playerInst )
	playerInst.set_owner( self )
	playerInst.translate( location )
	PlayerData.SetPlayer( playerInst )
	return playerInst

# Called when the node enters the scene tree for the first time.
func _ready():
	NPCDict.clear()
	LootDict.clear()
	SpawnPlayer( Vector3.ZERO )
