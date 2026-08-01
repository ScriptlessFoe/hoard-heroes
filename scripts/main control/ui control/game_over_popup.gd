extends Control
class_name UI_GameOver

@onready var panel:Anim_SlideFromEdge = %Panel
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
	panel.slide_in()
	set_process_unhandled_input(true)
	await selection

func set_label(isWin:bool) -> void:
	if isWin:
		label.text = "You Win!"
		GlobalAudioPlayer.crowdCheerSound.emit()
	else:
		label.text = "You Lost..."
		GlobalAudioPlayer.crowdSadSound.emit()

func _close_prompt() -> void:
	selection.emit()
	panel.slide_out()
	panel.tween.tween_callback(func(): hide())
	set_process_unhandled_input(false)

func _on_button_pressed() -> void:
	_close_prompt()
