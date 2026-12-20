extends CharacterBody2D
const SPEED = 280.0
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
	# Animation
	sprite_2d.animation = "default"
	
	# Add the gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Get the input direction and handle the movement/deceleration
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, 10)
	
	# ===== RECORDING SYSTEM =====
	# Press SPACE to start/stop recording (changed from ESC)
	if Input.is_action_just_pressed("ui_accept"):
		print("SPACE KEY DETECTED!")  # Debug print
		
		if not is_recording:
			# Start recording
			is_recording = true
			current_recording = []
			record_start_time = Time.get_ticks_msec() / 1000.0
			print("🔴 Recording started!")
		else:
			# Stop recording and create ghost
			is_recording = false
			if current_recording.size() > 0:
				spawn_ghost()
			else:
				print("❌ No recording data to create ghost!")
			print("⏹️ Recording stopped!")
	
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
			print("✅ Recording complete! Auto-stopped after 3 seconds.")
	# ===== END RECORDING SYSTEM =====
	
	move_and_slide()
	
	var isleft = velocity.x < 0
	sprite_2d.flip_h = isleft

func spawn_ghost():
	print("📍 Player position when spawning ghost: ", global_position)
	print("📊 Recording has ", current_recording.size(), " frames")
	
	var ghost = GhostScene.instantiate()
	ghost.recording_data = current_recording.duplicate()
	ghost.global_position = global_position  # Set initial position
	get_parent().add_child(ghost)
	echoes.append(ghost)
	
	print("👻 Ghost spawned at: ", ghost.global_position)
