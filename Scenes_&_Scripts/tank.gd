extends CharacterBody2D

const SPEED = 100.0

@export var speed: float = 100.0

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = -1
	if direction:
		velocity.x = direction * SPEED
	
	move_and_slide()
	
func die():
	queue_free()
	
func _ready():
	pass
	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	
	if GameManager.player != null:
		print("Found player via GameManager! Calling lose_heart.")
		GameManager.player.lose_heart()
	else:
		print("Error: GameManager doesn't have a player reference!")
	# Clean up memory
	queue_free()
