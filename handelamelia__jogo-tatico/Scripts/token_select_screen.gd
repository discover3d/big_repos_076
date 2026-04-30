extends Control
@onready var button: Button = $Button
@onready var button2: Button = $Button2
@onready var instructionLabel: Label = $instruction
@export var damageTokens = {}
@export var supportTokens = {} 
var playerTokenList
var button1Choice
var button2Choice
var stage := 0

func _ready() -> void:
	playerTokenList = InfoContainer.tokens
	setInitial()

func setInitial():
	button1Choice=damageTokens.keys()[0]
	button2Choice=damageTokens.keys()[1]
	button.text=button1Choice + "\n" + damageTokens[button1Choice]
	button2.text=button2Choice + "\n" + damageTokens[button2Choice] 

func randomizeButtons(tokenType):
	if tokenType == "support":
		button1Choice=supportTokens.keys()[randi_range(0, supportTokens.size()-1)]
		while true:
			button2Choice=supportTokens.keys()[randi_range(0, supportTokens.size()-1)]
			if button2Choice != button1Choice:
				break
		button.text=button1Choice + "\n" + supportTokens[button1Choice]
		button2.text=button2Choice + "\n" + supportTokens[button2Choice] 
	
	

func addToken(tokenSelected):
	playerTokenList[playerTokenList.size()] = tokenSelected
	print(playerTokenList.values())
	pass

func _on_button1_pressed() -> void:
	addToken(button1Choice)
	if stage == 0:
		instructionLabel.text="Selecione o segundo personagem entre os disponiveis"
		randomizeButtons("support")
		stage+=1
	else: if stage == 1:
		InfoContainer.tokens=playerTokenList
		get_tree().change_scene_to_file("res://scenes/battle_scene.tscn")
	
	
	


func _on_button2_pressed() -> void:
	addToken(button2Choice)
	if stage == 0:
		instructionLabel.text="Selecione o segundo personagem entre os disponiveis"
		randomizeButtons("support")
		stage+=1
	else: if stage == 1:
		InfoContainer.tokens=playerTokenList
		get_tree().change_scene_to_file("res://scenes/battle_scene.tscn")
		
