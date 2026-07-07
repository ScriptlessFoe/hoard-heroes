extends Control
class_name GameUI

@onready var endTurnButton:Button = %"End turn button"
@onready var balconyVisualController:BalconyVisualController = %"Balcony Visual Controller"

@onready var characterSelectPrompt:UI_CharacterSelection = %"Character Selection"
@onready var gameOverPrompt:UI_GameOver = %"Game Over Popup"

func _ready() -> void:
	pass

func character_selection_prompt(characterSelection:Array[GlobalEnums.BalconyCharacters]) -> GlobalEnums.BalconyCharacters:
	var selectedCharacter:GlobalEnums.BalconyCharacters = await characterSelectPrompt.prompt(characterSelection)
	return selectedCharacter

func set_balcony_character(loc:GlobalEnums.BalconyLocation, character:GlobalEnums.BalconyCharacters) -> void:
	balconyVisualController.set_balcony_character(loc, character)

func game_over_prompt(isWin:bool) -> void:
	await gameOverPrompt.prompt(isWin)

# signals
func _on_end_turn(turnNumber:int) -> void:
	pass

func _on_end_wave(waveNumber:int) -> void:
	pass

func _on_end_turn_button_pressed() -> void:
	endTurnButton.disabled = true
	GlobalSignalBus.endTurnSignal.emit()
	endTurnButton.disabled = false

func _on_spawn_fire_appliers_button_down() -> void:
	var area:Array[Vector2i] = [Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1)]
	GlobalSignalBus.spawnApplierGroup.emit(get_global_mouse_position(), area, "fire", 1)

func _on_spawn_water_appliers_button_down() -> void:
	var area:Array[Vector2i] = [Vector2i(0, 0), Vector2i(0, 1), Vector2i(0, -1)]
	GlobalSignalBus.spawnApplierGroup.emit(get_global_mouse_position(), area, "water", 1)
