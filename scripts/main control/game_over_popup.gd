extends Control
class_name UI_GameOver

@onready var label:Label = %Label
@onready var button:Button = %MainMenuBut

var characterSpriteLoader:CharacterSpriteLoader = CharacterSpriteLoader.new()
var characterNameDict:CharacterNameDict = CharacterNameDict.new()

signal selection()

func _ready() -> void:
	set_process_unhandled_input(false)
	button.pressed.connect(_on_button_pressed)
	hide()

func prompt(isWin:bool) -> void:
	set_label(isWin)
	show()
	set_process_unhandled_input(true)
	await selection

func set_label(isWin:bool) -> void:
	if isWin:
		label.text = "You Win!"
	else:
		label.text = "You Lost..."

func _close_prompt() -> void:
	set_process_unhandled_input(false)
	selection.emit()
	hide()

func _on_button_pressed() -> void:
	_close_prompt()
