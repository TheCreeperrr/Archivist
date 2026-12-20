extends CharacterBody2D
const SPEED = 400.0
const JUMP_VELOCITY = -900.0
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D

# Echo Recording System
var is_recording = false
var current_recording = []
var record_start_time = 0.0
var max_record_time = 3.0  # 3 seconds

# Store all ghost echoes
var echoes = []

# Reference to the ghost scene
var GhostScene = preload("res://scenes/characters/ghost.tscn")

func _physics_process(delta: float) -> void:
	# Just use default animation
	sprite_2d.animation = "default"
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, 10)
	
	# ===== RECORDING SYSTEM =====
	# Press ESC to start/stop recording
	if Input.is_action_just_pressed("ui_cancel"):
		if not is_recording:
			# Start recording
			is_recording = true
			current_recording = []
			record_start_time = Time.get_ticks_msec() / 1000.0
			print("Recording started!")
		else:
			# Stop recording and create ghost
			is_recording = false
			if current_recording.size() > 0:
				spawn_ghost()
			print("Recording stopped! Ghost created.")
	
	# While recording, save position every frame
	if is_recording:
		var elapsed = (Time.get_ticks_msec() / 1000.0) - record_start_time
		if elapsed < max_record_time:
			current_recording.append({
				"position": global_position,
				"flip": sprite_2d.flip_h
			})
		else:
			# Auto-stop after max time
			is_recording = false
			if current_recording.size() > 0:
				spawn_ghost()
			print("Recording complete! Ghost created.")
	# ===== END RECORDING SYSTEM =====
	
	move_and_slide()
	
	var isleft = velocity.x < 0
	sprite_2d.flip_h = isleft

func spawn_ghost():
	var ghost = GhostScene.instantiate()
	ghost.recording_data = current_recording.duplicate()
	get_parent().add_child(ghost)
	echoes.append(ghost)
	print("Ghost spawned with ", current_recording.size(), " frames")
