extends Control
class_name GameUI

@onready var endTurnButton:Button = %"End turn button"
@onready var endTurnPanel:UI_EndTurnPopup = %"Enemy Turn Panel"
@onready var endWavePanel:UI_EndWavePopup = %"Wave End Popup"
@onready var gameOverPrompt:UI_GameOver = %"Game Over Popup"

@onready var balconyVisualController:BalconyVisualController = %"Balcony Visual Controller"
@onready var characterSelectPrompt:UI_CharacterSelection = %"Character Selection"
@onready var characterUpgradePrompt:UI_CharacterUpgrade = %"Character Upgrade"

@onready var applierSpawnButtons:UI_ApplierSpawners = %ApplierSpawnButtons
signal applierSpawnButtonPressedBubbler(loc:GlobalEnums.BalconyLocation, spellIndex:int)

@onready var audienceCounter:UI_AudienceCounter = %"Audience Counter"
@onready var audienceEffectPopup:UI_AudienceEffectPopup = %"Audience Effect Panel"
@onready var enemyVisualQueue:UI_EnemyQueue = %EnemyQueue
@onready var hoardVisual:UI_HoardVisual = %"Hoard Visual"

@onready var pauseMenu:PauseMenu = %"Pause Menu"

func _ready() -> void:
	endTurnButton.disabled = true
	applierSpawnButtons.applierSpawnButtonPressed.connect(_on_applier_spawn_button_pressed)

func set_balcony_character(loc:GlobalEnums.BalconyLocation, character:GlobalEnums.BalconyCharacters) -> void:
	balconyVisualController.set_balcony_character(loc, character)

func set_spell_buttons(loc:GlobalEnums.BalconyLocation, color:Color, spellList:Array[Array], bonusMultiplier:int) -> void:
	applierSpawnButtons.set_buttons(loc, color, spellList, bonusMultiplier)

func disable_spell_button(loc:GlobalEnums.BalconyLocation, spellIndex:int) -> void:
	applierSpawnButtons.disable_button(loc, spellIndex)

func enable_spell_button(loc:GlobalEnums.BalconyLocation, spellIndex:int) -> void:
	applierSpawnButtons.enable_button(loc, spellIndex)

func enable_all_spell_buttons() -> void:
	applierSpawnButtons.enable_all_buttons()

func update_audience_count(audienceCount:int) -> void:
	audienceCounter.update_audience_label(audienceCount)

func audience_effect_popup(text:String) -> void:
	await audienceEffectPopup.open_panel(text)
	await audienceEffectPopup.close_panel()

func hoard_open_close_popup() -> void:
	await hoardVisual.open_panel()
	await hoardVisual.close_panel()

func activate_hoard_mangoes() -> void:
	hoardVisual.activate_mangoes()

func add_enemy_queue_panel(enemyType:GlobalEnums.EnemyType) -> void:
	await enemyVisualQueue.add_panel(enemyType)

func pop_enemy_queue_panel() -> void:
	await enemyVisualQueue.pop_panel()

func clear_enemy_queue_panels() -> void:
	await enemyVisualQueue.clear_queue()

# ui prompts
func character_selection_prompt(characterSelection:Array[GlobalEnums.BalconyCharacters]) -> GlobalEnums.BalconyCharacters:
	var selectedCharacter:GlobalEnums.BalconyCharacters = await characterSelectPrompt.prompt(characterSelection)
	return selectedCharacter

func character_upgrade_prompt(colors:Array[Color], spellList:Array[Array], replace:bool) -> int:
	var selectedUpgrade:int = await characterUpgradePrompt.prompt(colors, spellList, replace)
	return selectedUpgrade

func game_over_prompt(isWin:bool) -> void:
	await gameOverPrompt.prompt(isWin)

# signals
func _on_end_turn(turnNumber:int) -> void:
	endTurnButton.disabled = true
	await endTurnPanel.open_panel()
	
	endTurnButton.text = "End Turn " + str(turnNumber+2)

func _on_start_turn() -> void:
	print("gameUI: awaiting end turn panel close")
	endTurnButton.disabled = false
	await endTurnPanel.close_panel()
	endTurnPanel.unblock_input()

func _on_end_wave(waveNumber:int) -> void:
	if waveNumber != 0:
		await endWavePanel.open_panel(waveNumber)
		await endWavePanel.close_panel()

func _on_applier_spawn_button_pressed(loc:GlobalEnums.BalconyLocation, spellIndex:int) -> void:
	applierSpawnButtonPressedBubbler.emit(loc, spellIndex)

func _on_end_turn_button_pressed() -> void:
	endTurnButton.disabled = true
	GlobalSignalBus.endTurnSignal.emit()
	endTurnButton.disabled = false

func _on_pause_button_pressed() -> void:
	pauseMenu._on_pause_button_pressed()
