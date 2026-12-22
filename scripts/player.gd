extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
const GROUND_ACCELERATION = 1100.0
const GROUND_BRAKING = 1500.0
const AIR_ACCELERATION = 700.0
const AIR_BRAKING = 350.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

# Get input direction : 1 -1 0
	var direction := Input.get_axis("move_left", "move_right")
	# flip the sprite
	if direction>0:
		animated_sprite.flip_h=false
	elif direction<0:
		animated_sprite.flip_h=true
	
	# Jump animations
	if is_on_floor():
		if direction==0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")

	# Play animations
	
		
	
	if direction:
		var acceleration := GROUND_ACCELERATION if is_on_floor() else AIR_ACCELERATION
		velocity.x = move_toward(velocity.x, direction * SPEED, acceleration * delta)
	else:
		var braking := GROUND_BRAKING if is_on_floor() else AIR_BRAKING
		velocity.x = move_toward(velocity.x, 0, braking * delta)

	move_and_slide()
