extends Node

@export var pressure_plate_1: Area2D
@export var pressure_plate_2: Area2D
@export var pressure_plate_3: Area2D
@export var goal_flag: Area2D
@export var trophy: Node2D

var puzzle_solved = false

func _ready():
	if goal_flag:
		goal_flag.visible = false
	if trophy:
		trophy.visible = false

func _process(_delta):
	# Check if all 3 plates are pressed RIGHT NOW
	var all_pressed = false
	
	if pressure_plate_1 and pressure_plate_2 and pressure_plate_3:
		all_pressed = pressure_plate_1.is_pressed and pressure_plate_2.is_pressed and pressure_plate_3.is_pressed
	
	# Show/hide trophy based on current state
	if trophy:
		trophy.visible = all_pressed
	
	# Only unlock goal flag permanently once puzzle is solved
	if all_pressed and not puzzle_solved:
		puzzle_solved = true
		
		if goal_flag:
			goal_flag.visible = true
		
		print("🚩 PUZZLE SOLVED! Goal flag appeared!")
