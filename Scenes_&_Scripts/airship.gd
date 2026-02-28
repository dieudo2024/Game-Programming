extends Area2D

@export var speed: float = 200.0
var direction: Vector2 = Vector2.LEFT

func _ready():
	var tween_sprite = create_tween()
	tween_sprite.set_loops()
	tween_sprite.tween_property($Sprite2D, "position", Vector2(0,100), 2)
	tween_sprite.tween_property($Sprite2D, "position", Vector2(0,-100), 2)
	var tween_collision = create_tween()
	tween_collision.set_loops()
	tween_collision.tween_property($CollisionShape2D, "position", Vector2(0,100), 2)
	tween_collision.tween_property($CollisionShape2D, "position", Vector2(0,-100), 2)
	
	 
func _physics_process(delta):
	position += direction * speed * delta

func trigger_explode():
	$Sprite2D.visible = false
	$AnimatedSprite2D.visible = true
	$AnimatedSprite2D.play("explosion")

func _on_animated_sprite_2d_animation_finished():
	queue_free()


var health: int = 3 # 3 shots to get destroyed

func take_damage(amount: int):
	health -= amount
	print("Balloon hit! Health: ", health)
	
	if health <= 0:
		trigger_explode()

func die():
	trigger_explode()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:

	if GameManager.player != null:
		# Printing for debugging purposes
		print("Found player via GameManager! Calling lose_heart.")
		GameManager.player.lose_heart()
	else:
		# Printing for debugging purposes
		print("Error: GameManager doesn't have a player reference!")
	# Clean up memory
	queue_free()
