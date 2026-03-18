extends Area2D

@onready var animate_Sprite = $AnimatedSprite2D
@onready var collision = $CollisionShape2D
@onready var pickup_sound = $AudioStreamPlayer2D

func _on_body_entered(body: Node2D) -> void: #comprueba se un objeto a entrado
	if body.is_in_group("Player"): #comprueba si el Player a entrado
		body.add_coin()
		animate_Sprite.visible = false
		collision.disabled = true
		pickup_sound.play()
		pickup_sound.finished.connect(_on_sound_finished)	

func _on_sound_finished():
	queue_free()
