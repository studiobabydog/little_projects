extends CharacterBody2D

@onready var _animated_sprite = $PC_art

func _process(_delta):
	_animated_sprite.play("idle")
