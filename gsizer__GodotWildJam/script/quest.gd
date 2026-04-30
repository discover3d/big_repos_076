extends Node

class_name Quest

const ClassLabels : Array = [ "Travel", "Retrieve", "Kill" ]
const RewardLabels : Array = [ "Experience", "Loot", "Information" ]
const StateLabels : Array = [ "Abandoned", "Accepted", "Available", "Completed", "Delayed", "Failed" ]

enum Classification { Travel=0, Retrieve=1, Kill=2 }
enum RewardType { Experience=0, Loot=1, Information=2 }
enum States { Abandoned=0, Accepted=1, Available=2, Complete=3, Delayed=4, Failed=5 }

@export var Title : String = "Quest Title"
@export var ShortText : String = "A brief description"
@export var StoryText : String = "A description telling a story"
@export var Category : Classification
@export var Source : Node3D
@export var TravelPoints : Array = [ Vector3.ZERO, Vector3.ZERO ]
@export var TargetItem : GameLoot
@export var TargetCharacter : NPC
@export var Reward : RewardType
@export var RewardOptions : Array = []
@export var Status : States

func Randomize() -> void:
	Category = randi_range( 0 , Classification.size() - 1 ) as Classification
	Reward = randi_range( 0 , RewardType.size() - 1 ) as RewardType
	TargetItem.Randomize()
	
	Title = "{CLASS} {TARGET} for {REWARD}"

func Generate() -> void:
	var s : String = "{CLASS} {TARGET} for {REWARD}".format( { "CLASS":ClassLabels[ Category ] } )
	match Classification:
		Classification.Travel:
			# currently injects a Vector3 instead of a name/label
			s = s.format( { "TARGET":TravelPoints[1] } )
		Classification.Retrieve:
			s = s.format( { "TARGET":TargetItem.Name } )
		Classification.Kill:
			s = s.format( { "TARGET":TargetCharacter.Name } )
	Title = s.format( { "REWARD":RewardLabels[ Reward ] } )
	RewardOptions.clear()
	for i in range(3):
		var gameItem := GameLoot.new()
		gameItem.Randomize()
		RewardOptions.append(gameItem)

func _init():
	Generate()
