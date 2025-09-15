extends Button
class_name CommandCard

var command_text: String = "":
	set(value):
		command_text = value
		text = value   # usa o texto do próprio Button

var is_correct: bool = false
