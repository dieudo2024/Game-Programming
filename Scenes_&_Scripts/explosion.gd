extends Area2D

func _ready():
	# Play the animation immediately
	if $AnimatedSprite2D:
		$AnimatedSprite2D.play("explosion") # Ensure name matches your animation

	# Check for enemies the moment it appears
	# Wait a tiny fraction of a second for physics to update
	await get_tree().create_timer(0.1).timeout
	
	var targets = get_overlapping_bodies() # Since Tank is a CharacterBody2D
	var areas = get_overlapping_areas()    #  Balloon is an Area2D
	
	# Check Bodies (Tanks)
	for body in targets:
		if body.is_in_group("enemies") and body.has_method("die"):
			body.die()
			
	# Check Areas (Balloons)
	for area in areas:
		if area.is_in_group("enemies") and area.has_method("take_damage"):
			print("Got 1")
			area.die()

	# Disappear after the animation
	if $AnimatedSprite2D.is_playing():
		await $AnimatedSprite2D.animation_finished
	queue_free()
