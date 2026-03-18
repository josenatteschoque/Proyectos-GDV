extends Control

#Boton de jugar
func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Mapa.tscn")	

#Boton de salir
func _on_quit_pressed() -> void:
	get_tree().quit()
