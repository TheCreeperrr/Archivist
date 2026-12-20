extends Control

@onready var confetti = $GPUParticles2D
@onready var sound = $AudioStreamPlayer

func _ready():
	visible = false

func show_win():
	visible = true
	confetti.restart()
	confetti.emitting = true
	sound.play()
