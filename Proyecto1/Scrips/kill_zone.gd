extends Area2D

#funcion que reinicia el juego cuando cae al vacio
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		get_tree().reload_current_scene()
