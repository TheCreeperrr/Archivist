extends Area2D

@onready var sprite = $AnimatedSprite2D

func _ready():
	body_entered.connect(_on_body_entered)
	# Start with idle animation
	sprite.animation = "idle"
	sprite.play()

func _on_body_entered(body):
	if body.is_in_group("player"):
		# Switch to "out" animation on touch
		sprite.animation = "out"
		sprite.play()
		
		print("🏆 YOU WIN! Level Complete!")
		
		# Wait a moment to show animation, then pause
		await get_tree().create_timer(1.0).timeout
		get_tree().paused = true
