extends Node2D

@onready var npc_scene : PackedScene = load( "res://Scenes/non_player_character.tscn" )
@onready var item_scene : PackedScene = load( "res://Scenes/game_item.tscn" )

var SpawnPoints : Array[Node] = []
var ItemSpawnDelay : float = 10.0
var ItemSpawnTimer : Timer = Timer.new()

var NPCSpawnTimer : Timer
var NPCSpawnCount : int = 0
var NPCSpawnDelay : float = 1.0
var NPCSpawnWave : int = 1
var NPCsRemaining : int = 2

func _ready() -> void:
	SpawnPoints = get_tree().get_nodes_in_group( "Spawns" )
	InitItemSpawnTimer()
	InitNPCSpawnTimer()
	SpawnNPCNextWave()

func InitItemSpawnTimer() -> void:
	ItemSpawnTimer.one_shot = false
	ItemSpawnTimer.wait_time = ItemSpawnDelay
	ItemSpawnTimer.timeout.connect( SpawnItem )
	add_child( ItemSpawnTimer )
	ItemSpawnTimer.set_owner( self )
	ItemSpawnTimer.start()

func SpawnItem() -> void:
	var randSpawn : Marker2D =  SpawnPoints[ randi_range( 0, SpawnPoints.size()-1 ) ] as Marker2D
	var inst = item_scene.instantiate()
	add_child(inst)
	inst.set_owner( self )
	inst.global_position = randSpawn.global_position

func InitNPCSpawnTimer() -> void:
	NPCSpawnTimer = Timer.new()
	add_child( NPCSpawnTimer )
	NPCSpawnTimer.set_owner( self )
	NPCSpawnTimer.wait_time = NPCSpawnDelay
	NPCSpawnTimer.one_shot = false
	NPCSpawnTimer.timeout.connect( SpawnNPC )

func SpawnNPCNextWave()->void:
	NPCSpawnCount = 0
	NPCSpawnTimer.start()

func SpawnNPC() -> void:
	var spawnPoint : Marker2D = SpawnPoints[ randi_range( 0, SpawnPoints.size()-1 ) ]
	var inst = npc_scene.instantiate()
	add_child( inst )
	inst.set_owner( self )
	inst.global_position = spawnPoint.global_position
	NPCSpawnCount = NPCSpawnCount + 1
	if NPCSpawnCount == NPCSpawnWave + 1:
		NPCSpawnTimer.stop()

func HandleNPCDeath() -> void:
	NPCsRemaining -= 1
	if NPCsRemaining == 0:
		NPCSpawnWave += 1
		NPCsRemaining = NPCSpawnWave + 1
		SpawnNPCNextWave()
