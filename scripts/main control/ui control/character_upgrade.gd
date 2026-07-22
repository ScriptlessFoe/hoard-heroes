extends Control
class_name UI_CharacterUpgrade

@onready var animatedPanel:Anim_SlideFromEdge = %PanelContainer
@onready var spellOptionButtons:Array[ApplierSpawnButton] = [%SpellOption1, %SpellOption2, %SpellOption3]
@onready var promptLabel:Label = %Prompt

var characterNameDict:CharacterNameDict = CharacterNameDict.new()

signal selection(number:int)

func _ready() -> void:
	set_process_unhandled_input(false)
	spellOptionButtons[0].pressed.connect(_on_button_1_pressed)
	spellOptionButtons[1].pressed.connect(_on_button_2_pressed)
	spellOptionButtons[2].pressed.connect(_on_button_3_pressed)
	hide()

func prompt(colors:Array[Color], spellList:Array[Array], replace:bool) -> int:
	if replace:
		promptLabel.text = "Choose a Spell to Replace"
	else:
		promptLabel.text = "Choose a Character Spell Upgrade"
	
	set_buttons(colors, spellList)
	show()
	animatedPanel.slide_in()
	set_process_unhandled_input(true)
	queue_redraw()
	var spellIndex = await selection
	return spellIndex

func set_buttons(colors:Array[Color], spellList:Array[Array]) -> void:
	for i in range(3):
		var button:Button = spellOptionButtons[i]
		if i < spellList.size():
			var applierArea:Array[Vector2i]
			applierArea.assign(spellList[i][2])
			button.setup_button(applierArea, colors[i], spellList[i][3], spellList[i][0])
			button.show()
			button.disabled = false
			button.queue_redraw()
		else:
			button.hide()
			button.disabled = true

func _close_prompt(number:int) -> void:
	selection.emit(number)
	for button:Button in spellOptionButtons:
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
