extends Node2D

const enemy_speed = 60

var direction = 1

@onready var raycast_right: RayCast2D = $raycast_right
@onready var raycast_left: RayCast2D = $raycast_left
@onready var animated_sprite = $enemy_art

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# if the enemy is near an object on its right, flip
	if raycast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	# if the enemy is near an object on its left, flip
	if raycast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
	position.x += direction * enemy_speed * delta
