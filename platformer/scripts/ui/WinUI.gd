extends CanvasLayer

@onready var panel = $Panel
@onready var win_label = $Panel/WinLabel
@onready var confetti = $Panel/Confetti
@onready var sound = $Panel/WinSound

func _ready():
	panel.visible = false

func show_win():
	panel.visible = true
	win_label.text = "YOU WIN!"
	confetti.emitting = true
	sound.play()
	get_tree().paused = true
