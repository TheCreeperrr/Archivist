extends Node

@export var pressure_plate_1: Area2D
@export var pressure_plate_2: Area2D
@export var pressure_plate_3: Area2D
@export var goal_flag: Area2D
@export var trophy: Node2D
@export var bar_gate: StaticBody2D  # Assign this in Inspector

var puzzle_solved = false

func _ready():
	pass

func _process(_delta):
	if puzzle_solved:
		return
	
	# Check if all 3 plates are pressed
	var all_pressed = false
	if pressure_plate_1 and pressure_plate_2 and pressure_plate_3:
		all_pressed = pressure_plate_1.is_pressed and pressure_plate_2.is_pressed and pressure_plate_3.is_pressed
	
	if bar_gate:
		if all_pressed:
			# Check if ghosts are pressing (not just player)
			var ghost_count = 0
			ghost_count += count_ghosts_on_plate(pressure_plate_1)
			ghost_count += count_ghosts_on_plate(pressure_plate_2)
			ghost_count += count_ghosts_on_plate(pressure_plate_3)
			
			if ghost_count >= 3:
				# PERMANENTLY SOLVED - all 3 ghosts on rocks
				puzzle_solved = true
				bar_gate.queue_free()
				print("🏆 PUZZLE SOLVED! All 3 ghosts in place!")
			else:
				# Player touching - temporarily hide gate
				bar_gate.visible = false
		else:
			# Not all pressed - show gate again
			bar_gate.visible = true

func count_ghosts_on_plate(plate: Area2D) -> int:
	var ghost_count = 0
	var bodies = plate.get_overlapping_bodies()
	for body in bodies:
		if body.is_in_group("ghost"):
			ghost_count += 1
	return ghost_count
