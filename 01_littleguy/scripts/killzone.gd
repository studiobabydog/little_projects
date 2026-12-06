extends Area2D

@onready var timer = $kz_timer

func _on_body_entered(body: Node2D) -> void:
	print("you died :(")
	timer.start()
	# slows time down when you die
	Engine.time_scale = 0.5
	# the body entering the kz is the player
	body.get_node("PC_coll").queue_free()
	
func _on_kz_timer_timeout() -> void:
	# resets time to normal speed after you die
	Engine.time_scale = 1
	# reloads the game when you die
	get_tree().reload_current_scene()
