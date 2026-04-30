extends Node

class_name GameController

var GraphicalMenu : PackedScene

var menuInst

# Called when the node enters the scene tree for the first time.
func _ready():
	GraphicalMenu = load( "res://Scenes/main_level.tscn" )
	menuInst = GraphicalMenu.instantiate()
	add_child( menuInst )
