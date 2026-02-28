extends RigidBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

@export var explosion_scene = preload("res://Scenes_&_Scripts/explosion.tscn")

func _on_explosion_timer_timeout():
	explode()
	
func explode():
	if explosion_scene:
		var exp_instance = explosion_scene.instantiate()
		exp_instance.global_position = global_position
		# 2 times normal size
		exp_instance.scale = Vector2(2, 2) 
		get_tree().root.add_child(exp_instance)
	
	queue_free() # This deletes the BOMB, which is correct.
