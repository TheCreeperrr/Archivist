extends Camera2D

# Zoom limits (lower value = more zoomed in)
@export var min_zoom: float = 2.5  # Maximum zoom in
@export var max_zoom: float = 5.0  # Maximum zoom out

# Zoom speed
@export var zoom_speed: float = 0.2

func _ready():
	# Set initial zoom
	zoom = Vector2(4.0, 4.0)

func _input(event):
	if event is InputEventMouseButton:
		# Scroll up (zoom in)
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			var new_zoom = zoom.x - zoom_speed
			new_zoom = clamp(new_zoom, min_zoom, max_zoom)
			zoom = Vector2(new_zoom, new_zoom)
		
		# Scroll down (zoom out)
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
			var new_zoom = zoom.x + zoom_speed
			new_zoom = clamp(new_zoom, min_zoom, max_zoom)
			zoom = Vector2(new_zoom, new_zoom)
