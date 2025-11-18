extends CharacterBody3D

func _physics_process(delta):
	# Gravity (pulls down)
	if not is_on_floor():
		velocity.y -= get_gravity().y * delta  # ~9.8 * 60 FPS
	
	move_and_slide()  # Applies physics + collisions
