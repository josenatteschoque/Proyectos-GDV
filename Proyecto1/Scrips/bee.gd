extends Node2D

#Funcion que cuando el Player golpee en la cabeza a la abeja la mate 
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.velocity.y=-300 #esto hace que cuando colisione con la abeja por arriba salte el Player
		queue_free()

#Funcion para que cuando el Player choque con la abeja reiniicie el juego
func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		get_tree().reload_current_scene() #esta linea reinicia el juego!
