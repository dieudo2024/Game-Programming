extends Area2D

@export var speed: float = 800.0
@onready var sprite = $LaserSprite2D

var timer: float = 0.0
var flip_interval: float = 0.1 # Adjust this for faster/slower pulsing

func _physics_process(delta):
	
	# Move the laser forward
	position.x += speed * delta
	
	# Handle the flipping animation
	timer += delta
	if timer >= flip_interval:
		sprite.flip_v = !sprite.flip_v # Toggles between flipped and normal
		timer = 0.0 # Reset timer

func _on_area_entered(area):
	# Requirement: Laser must be STOPPED by anything in the 'enemies' group
	if area.is_in_group("enemies"):
		
		# If the enemy has the 'take_damage' function (the Balloon), call it
		if area.has_method("take_damage"):
			area.take_damage(1)
		
		# For the Tank: it doesn't have 'take_damage', so it just blocks the laser
		# For the Balloon: it takes damage, then the laser disappears
		queue_free() # This makes the laser disappear (it "stops")

func _on_body_entered(area):
		# Requirement: Laser must be STOPPED by anything in the 'enemies' group
	if area.is_in_group("enemies"):
		
		# If the enemy has the 'take_damage' function (the Balloon), call it
		if area.has_method("take_damage"):
			area.take_damage(1)
		
		# For the Tank: it doesn't have 'take_damage', so it just blocks the laser
		# For the Balloon: it takes damage, then the laser disappears
		queue_free() # This makes the laser disappear (it "stops")
