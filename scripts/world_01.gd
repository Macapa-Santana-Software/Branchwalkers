extends Node2D

@onready var player     : CharacterBody2D = $player
@onready var camera     : Camera2D        = $camera

@onready var quiz: Control = $Hub/Quiz    # caminho conforme a hierarquia acima


func _ready() -> void:
	player.follow_camera(camera)

#func _unhandled_input(event: InputEvent) -> void:
#	if event.is_action_pressed("toggle_terminal"):
#		_toggle_quiz()
#	# (opcional) ESC fecha
#	elif event.is_action_pressed("ui_cancel") and quiz.visible:
#		_close_quiz()

#func _unhandled_input(event: InputEvent) -> void:
# 	if event.is_action_pressed("toggle_terminal"):
# 		if quiz.visible:
# 			_close_quiz()
# 		else:
# 			_open_quiz()
# 	elif event.is_action_pressed("ui_cancel") and quiz.visible:
# 		_close_quiz()

#func _open_quiz() -> void:
# 	quiz.visible = true
# 	get_tree().paused = true

#func _close_quiz() -> void:
# 	quiz.visible = false
# 	get_tree().paused = false

#func _toggle_quiz() -> void:
# 	if quiz.visible:
# 		_close_quiz()
# 	else:
# 		_open_quiz()





func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_terminal"):
		if quiz.visible:
			_close_quiz()
		else:
			_open_quiz()
	elif event.is_action_pressed("ui_cancel") and quiz.visible:
		_close_quiz()

func _open_quiz() -> void:
	quiz.visible = true
	get_tree().paused = true   # pausa o jogo

func _close_quiz() -> void:
	quiz.visible = false
	get_tree().paused = false  # despausa
