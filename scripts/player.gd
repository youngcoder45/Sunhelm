extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
const GROUND_ACCELERATION = 1100.0
const GROUND_BRAKING = 1500.0
const AIR_ACCELERATION = 700.0
const AIR_BRAKING = 350.0
const COYOTE_DURATION = 0.10
const JUMP_BUFFER_DURATION = 0.10
var coyote_time := 0.0
var jump_buffer_time := 0.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_on_floor():
		coyote_time = COYOTE_DURATION
	else:
		coyote_time = maxf(coyote_time - delta, 0.0)
	if Input.is_action_just_pressed("jump"):
		jump_buffer_time = JUMP_BUFFER_DURATION
	else:
		jump_buffer_time = maxf(jump_buffer_time - delta, 0.0)
	if jump_buffer_time > 0.0 and coyote_time > 0.0:
		velocity.y = JUMP_VELOCITY
		jump_buffer_time = 0.0
		coyote_time = 0.0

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
