extends Control
class_name GameUI

@onready var endTurnButton:Button = %"End turn button"
@onready var balconyVisualController:BalconyVisualController = %"Balcony Visual Controller"

@onready var characterSelectPrompt:UI_CharacterSelection = %"Character Selection"
@onready var characterUpgradePrompt:UI_CharacterUpgrade = %"Character Upgrade"
@onready var gameOverPrompt:UI_GameOver = %"Game Over Popup"

@onready var applierSpawnButtons:UI_ApplierSpawners = %ApplierSpawnButtons
signal applierSpawnButtonPressedBubbler(loc:GlobalEnums.BalconyLocation, spellIndex:int)

func _ready() -> void:
	applierSpawnButtons.applierSpawnButtonPressed.connect(_on_applier_spawn_button_pressed)

func set_balcony_character(loc:GlobalEnums.BalconyLocation, character:GlobalEnums.BalconyCharacters) -> void:
	balconyVisualController.set_balcony_character(loc, character)

func set_spell_buttons(loc:GlobalEnums.BalconyLocation, color:Color, spellList:Array[Array]) -> void:
	applierSpawnButtons.set_buttons(loc, color, spellList)

func disable_spell_button(loc:GlobalEnums.BalconyLocation, spellIndex:int) -> void:
	applierSpawnButtons.disable_button(loc, spellIndex)

# ui prompts
func character_selection_prompt(characterSelection:Array[GlobalEnums.BalconyCharacters]) -> GlobalEnums.BalconyCharacters:
	var selectedCharacter:GlobalEnums.BalconyCharacters = await characterSelectPrompt.prompt(characterSelection)
	return selectedCharacter

func character_upgrade_prompt(colors:Array[Color], spellList:Array[Array]) -> int:
	var selectedUpgrade:int = await characterUpgradePrompt.prompt(colors, spellList)
	return selectedUpgrade

func game_over_prompt(isWin:bool) -> void:
	await gameOverPrompt.prompt(isWin)

# signals
func _on_end_turn(turnNumber:int) -> void:
	pass

func _on_end_wave(waveNumber:int) -> void:
	pass

func _on_applier_spawn_button_pressed(loc:GlobalEnums.BalconyLocation, spellIndex:int) -> void:
	applierSpawnButtonPressedBubbler.emit(loc, spellIndex)

func _on_end_turn_button_pressed() -> void:
	endTurnButton.disabled = true
	GlobalSignalBus.endTurnSignal.emit()
	endTurnButton.disabled = false
