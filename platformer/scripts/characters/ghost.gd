extends CharacterBody2D

var recording_data = []
var current_frame = 0

@onready var sprite: AnimatedSprite2D = $Sprite2D

func _ready():
	# Make ghost semi-transparent and tinted blue
	modulate = Color(0.5, 0.5, 1.0, 0.6)
	add_to_group("ghost")
	print("Ghost ready with ", recording_data.size(), " frames to replay")
	
	# Set ghost to the FIRST position in recording (where player started)
	if recording_data.size() > 0:
		global_position = recording_data[0]["position"]
		sprite.flip_h = recording_data[0]["flip"]

func _physics_process(_delta):
	# Don't replay - just stay in place!
	# The ghost stays at the position where it was created
	sprite.animation = "default"
