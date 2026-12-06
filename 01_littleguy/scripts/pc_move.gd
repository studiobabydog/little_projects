extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0

# sprite animation
@onready var pc_art: AnimatedSprite2D = $PC_art

# physics processes
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	
	# sprite animations
	# if you're on the floor, run/idle
	if is_on_floor():
		if Input.is_action_pressed("move_right"):
			pc_art.flip_h = false
			pc_art.play("run")
		elif Input.is_action_pressed("move_left"):
			pc_art.flip_h = true
			pc_art.play("run")
		else:
			pc_art.play("idle")
	# if you're not on the floor, jump
	elif not is_on_floor():
		pc_art.play("jump")
	
	# default direction velocity handling
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func _process(_delta):
	pass
