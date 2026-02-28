extends CharacterBody2D

const SPEED = 400.0

# Projectile Scenes
@export var laser_scene = preload("res://Scenes_&_Scripts/laser.tscn")
@export var bomb_scene = preload("res://Scenes_&_Scripts/bomb.tscn")

# Timers (Must exist as children of the Player node)
@onready var laser_timer = $LaserTimer 
@onready var bomb_timer = $BombTimer 

func _ready():
	# This tells the global manager: "I am the player!"
	GameManager.player = self
	
	add_to_group("player")
	
func _physics_process(_delta):
	# Handle Basic Movement
	var direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * SPEED
	move_and_slide()

func _process(_delta):
	# Shooting Laser (Spacebar) - 2 per second
	if Input.is_action_just_pressed("ui_accept") and laser_timer.is_stopped():
		fire_projectile(laser_scene, Vector2(50, 0))
		laser_timer.start(0.5)

	# Dropping Bomb (B key) - 1 per second
	if Input.is_action_just_pressed("drop_bomb") and bomb_timer.is_stopped():
		fire_projectile(bomb_scene, Vector2(0, 30))
		bomb_timer.start(1.0) # Restart the cooldown!

func fire_projectile(scene, offset):
	if scene:
		var instance = scene.instantiate()
		instance.global_position = global_position + offset
		# Adding to root prevents the projectile from "following" the ship
		get_tree().root.add_child(instance)

# Reference the container holding the 5 hearts
@onready var hearts_container = $"../Hearts"
var current_health: int = 5

func lose_heart():
	print("Signal received! Current health before change: ", current_health)  
	if current_health > 0:
		current_health -= 1
		
		# Hide the heart corresponding to the lost health
		# e.g., if health becomes 4, hide hearts_container.get_child(4)
		var heart_to_hide = hearts_container.get_child(current_health)
		if heart_to_hide:
			heart_to_hide.visible = false
			
		print("Heart lost! Remaining: ", current_health)
	
	if current_health <= 0:
		game_over()

func game_over():
	# End the Game
	get_tree().quit()
