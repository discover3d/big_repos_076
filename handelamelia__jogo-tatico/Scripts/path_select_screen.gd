extends Control
@onready var token_list: Label = $TokenList


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for element in InfoContainer.tokens.values():
		token_list.text = token_list.text + "\n" + element
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	print("SELECIONOU O CAMINHO DA ESQUERDA")
	get_tree().change_scene_to_file("res://scenes/token_select_screen.tscn")
	


func _on_button_2_pressed() -> void:
	print("SELECIONOU O CAMINHO DO MEIO")
	get_tree().change_scene_to_file("res://scenes/token_select_screen.tscn")
	


func _on_button_3_pressed() -> void:
	print("SELECIONOU O CAMINHO DA DIREITA")
	get_tree().change_scene_to_file("res://scenes/token_select_screen.tscn")
	
