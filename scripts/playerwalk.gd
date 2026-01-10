extends CharacterBody2D
class_name player
@export var speed: float = 300.0

# Reference to the AnimatedSprite2D node
@onready var animated_sprite = $AnimatedSprite2D

# Track last non-zero direction for idle animations
var last_direction: Vector2 = Vector2.DOWN

func _physics_process(_delta: float) -> void:
	var input_vector := Vector2.ZERO
	
	# Get input
	if Input.is_action_pressed("ui_right") || Input.is_key_pressed(KEY_D):
		input_vector.x += 1
	if Input.is_action_pressed("ui_left") || Input.is_key_pressed(KEY_A):
		input_vector.x -= 1
	if Input.is_action_pressed("ui_down") || Input.is_key_pressed(KEY_S):
		input_vector.y += 1
	if Input.is_action_pressed("ui_up") || Input.is_key_pressed(KEY_W):
		input_vector.y -= 1

	# Normalize diagonal movement
	if input_vector.length() > 0:
		input_vector = input_vector.normalized()
		velocity = input_vector * speed
		move_and_slide()
		
		# Update last direction when moving
		last_direction = input_vector
		
		# Handle walking animations
		update_walking_animation(input_vector)
	else:
		# Handle idle animations
		update_idle_animation()

func update_walking_animation(direction: Vector2) -> void:
	if abs(direction.x) > abs(direction.y):
		animated_sprite.play("walk_side")
		animated_sprite.flip_h = (direction.x < 0)
	else:
		animated_sprite.flip_h = false
		if direction.y > 0:
			animated_sprite.play("walk_down")
		else:
			animated_sprite.play("walk_up")

func update_idle_animation() -> void:
	if abs(last_direction.x) > abs(last_direction.y):
		animated_sprite.play("idle_side")
		animated_sprite.flip_h = (last_direction.x < 0)
	else:
		animated_sprite.flip_h = false
		if last_direction.y > 0:
			animated_sprite.play("idle_down")
		else:
			animated_sprite.play("idle_up")
