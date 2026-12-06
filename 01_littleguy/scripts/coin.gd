extends Area2D

@onready var game_manager = %manager
@onready var coin_anim: AnimationPlayer = $coin_anim

func _on_body_entered(body: Node2D) -> void:
	game_manager.add_point()
	coin_anim.play("pickup")
