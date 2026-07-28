extends Control
class_name UI_CharacterSelection

@onready var animatedPanel:Anim_SlideFromEdge = %PanelContainer
@onready var charButtons:Array[Button] = [%"Character 1",%"Character 2",%"Character 3"]

var characterSpriteLoader:CharacterSpriteLoader = CharacterSpriteLoader.new()
var characterNameDict:CharacterNameDict = CharacterNameDict.new()

signal selection(number:int)

func _ready() -> void:
	set_process_unhandled_input(false)
	charButtons[0].pressed.connect(_on_button_1_pressed)
	charButtons[1].pressed.connect(_on_button_2_pressed)
	charButtons[2].pressed.connect(_on_button_3_pressed)
	hide()

func prompt(characterSelection:Array[GlobalEnums.BalconyCharacters]) -> GlobalEnums.BalconyCharacters:
	set_buttons(characterSelection)
	show()
	animatedPanel.slide_in()
	set_process_unhandled_input(true)
	var characterIndex = await selection
	return characterSelection[characterIndex]

func set_buttons(characterSelection:Array[GlobalEnums.BalconyCharacters]) -> void:
	for i in range(3):
		var button:Button = charButtons[i]
		if i < characterSelection.size():
			var character:GlobalEnums.BalconyCharacters = characterSelection[i]
			var characterObject:Character = characterNameDict.get_character_script(character).new()
			var color:Color = characterObject.color
			button.icon = characterSpriteLoader.get_character_sprite(character, characterSpriteLoader.SpriteType.PORTRAIT_DEFAULT)
			button.text = characterNameDict.get_character_name(character)
			button.add_theme_color_override("font_color", color)
			button.show()
			button.disabled = false
		else:
			button.hide()
			button.disabled = true

func _close_prompt(number:int) -> void:
	selection.emit(number)
	for button:Button in charButtons:
		button.disabled = true
	animatedPanel.slide_out()
	animatedPanel.tween.tween_callback(func(): hide())
	set_process_unhandled_input(false)

func _on_button_1_pressed() -> void:
	_close_prompt(0)

func _on_button_2_pressed() -> void:
	_close_prompt(1)

func _on_button_3_pressed() -> void:
	_close_prompt(2)
