extends Area2D

var is_pressed = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(_delta):
	# Check if anyone is still on the plate
	var bodies = get_overlapping_bodies()
	var someone_on_plate = false
	
	for body in bodies:
		if body.is_in_group("player") or body.is_in_group("ghost"):
			someone_on_plate = true
			break
	
	is_pressed = someone_on_plate
	
	# Visual feedback
	if is_pressed:
		$AnimatedSprite2D.modulate = Color(0, 1, 0)  # Green
	else:
		$AnimatedSprite2D.modulate = Color(1, 1, 1)  # Normal

func _on_body_entered(body):
	if body.is_in_group("player") or body.is_in_group("ghost"):
		print("Pressure plate pressed by: ", body.name)

func _on_body_exited(body):
	if body.is_in_group("player") or body.is_in_group("ghost"):
		print("Left pressure plate: ", body.name)
