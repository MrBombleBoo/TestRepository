extends CharacterBody3D

# How fast the player moves in meters per second.
@export var speed = 7
# The downward acceleration when in the air, in meters per second squared.
@export var fall_acceleration = 75

@onready var anim_player: AnimationPlayer = $Pivot/penguin2NewActions/AnimationPlayer
var target_velocity = Vector3.ZERO

# Public function: Play "Walking" from anywhere
func play_walking():
	if anim_player.has_animation("Walking"):
		anim_player.play("Walking")
		anim_player.speed_scale = 3.0
		print("Walking started from parent!")
	else:
		push_error("'Walking' not found! Available: ", anim_player.get_animation_list())

func _physics_process(delta):
	var direction = Vector3.ZERO

	if Input.is_action_pressed("move_right"):
		direction.x += 0.5
		play_walking()
	if Input.is_action_pressed("move_left"):
		direction.x -= 0.5
		play_walking()
	if Input.is_action_pressed("move_back"):
		direction.z += 0.5
		play_walking()
	if Input.is_action_pressed("move_forward"):
		direction.z -= 0.5
		play_walking()

	if direction != Vector3.ZERO:
		direction = direction.normalized()
		# Setting the basis property will affect the rotation of the node.
		$Pivot.basis = Basis.looking_at(direction)

	# Ground Velocity
	target_velocity.x = direction.x * speed
	target_velocity.z = direction.z * speed

	# Vertical Velocity
	if not is_on_floor(): # If in the air, fall towards the floor. Literally gravity
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)

	# Moving the Character
	velocity = target_velocity
	move_and_slide()
