extends Control


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/token_select_screen.tscn")

func _on_button_2_pressed() -> void:
	pass # Replace with function body.


func _on_exit_pressed() -> void:
	get_tree().quit()
