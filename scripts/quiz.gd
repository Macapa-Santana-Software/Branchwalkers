# Quiz.gd
extends Control

@onready var question_label: Label      = $Center/Panel/VBox/Question
@onready var cards_row: HBoxContainer   = $Center/Panel/VBox/CardsRow
@onready var feedback_label: Label      = $Center/Panel/VBox/Feedback

@export var card_scene: PackedScene     # arraste aqui o Card.tscn pelo editor

# Modelo simples de desafio
class Challenge:
	var prompt: String
	var correct: String
	var distractors: Array[String]
	var success_msg: String
	var hint: String

var prompt: String
var correct: String
var distractors: Array[String]
var success_msg: String
var hint: String

# Para esta primeira missão: git add (apenas confirmação)
var challenges: Array = []

var idx := 0
var locked := false  # trava cliques enquanto dá feedback

func _ready() -> void:
	feedback_label.text = ""

	# Defina a 1ª missão
	var ch := Challenge.new()
	ch.prompt = "Escolha o comando correto"
	ch.correct = "git add ."
	ch.distractors = ["git add -m", "git add commit"]  # exemplos errados para agora
	ch.success_msg = "Repositório inicializado com sucesso."
	ch.hint = "Dica: use '.' para o diretório atual."
	challenges.append(ch)

	_show_challenge(idx)

func _show_challenge(i: int) -> void:
	_clear_cards()
	locked = false
	feedback_label.text = ""

	var ch: Challenge = challenges[i]
	question_label.text = ch.prompt

	var options := ch.distractors.duplicate()
	options.append(ch.correct)
	options.shuffle()

	for cmd in options:
		var card := card_scene.instantiate() as CommandCard
		card.command_text = cmd
		card.is_correct = (cmd == ch.correct)
		card.pressed.connect(func():
			_on_card_pressed(card, ch)
		)
		cards_row.add_child(card)

func _on_card_pressed(card: CommandCard, ch: Challenge) -> void:
	if locked:
		return
	locked = true

	# Marca visualmente as cartas (verde/vermelho) e desabilita
	for c in cards_row.get_children():
		c.disabled = true
		var text := (c as CommandCard).command_text
		if text == ch.correct:
			c.add_theme_color_override("font_color", Color(0.2, 0.9, 0.2)) # verde
		elif c == card:
			c.add_theme_color_override("font_color", Color(0.95, 0.3, 0.3)) # vermelho

	# Feedback
	if card.is_correct:
		feedback_label.text = ch.success_msg
	else:
		feedback_label.text = "❌ Quase… " + ch.hint

	# Para esta missão, após acerto apenas mostramos confirmação e mantemos a tela.
	# Se quiser avançar automaticamente ao próximo desafio:
	# await get_tree().create_timer(0.9).timeout
	# idx = (idx + 1) % challenges.size()
	# _show_challenge(idx)
	# locked = false

func _clear_cards() -> void:
	for child in cards_row.get_children():
		child.queue_free()
