extends Node
class_name PlayerManager

@export var maxBalconyCharacters:int = 3

@onready var gameUI:GameUI = %"Game UI"

var characterNameDict:CharacterNameDict = CharacterNameDict.new()

var balconyCharacters:Dictionary[GlobalEnums.BalconyLocation, Character]
var balconyCharactersEnum:Dictionary[GlobalEnums.BalconyLocation, GlobalEnums.BalconyCharacters]

var bonusActive:bool = false
var bonusMultiplier:int = 1

func _ready() -> void:
	gameUI.applierSpawnButtonPressedBubbler.connect(_on_applier_spawner_button_pressed)
	GlobalSignalBus.activateBonusMulti.connect(_on_bonus_multiplier_activate)

func init_player_manager(startCharacterNum:int, startCharacters:Array[GlobalEnums.BalconyCharacters]) -> void:
	update_all_spell_buttons()
	for i in range(startCharacterNum):
		await select_balcony_character(startCharacters)
		await get_tree().process_frame
	gameUI.enable_all_spell_buttons()

func select_balcony_character(characterSelection:Array[GlobalEnums.BalconyCharacters]) -> void:
	if balconyCharacters.size() >= maxBalconyCharacters:
		return
	
	var pruned_selection:Array[GlobalEnums.BalconyCharacters]
	# remove characters already selected
	for character:GlobalEnums.BalconyCharacters in characterSelection:
		if character not in balconyCharactersEnum.values():
			pruned_selection.append(character)
	
	# reduce list to 3 or less
	while pruned_selection.size() > 3:
		pruned_selection.pop_at(randi()%pruned_selection.size())
	
	if pruned_selection.is_empty():
		return
	
	var newCharacter = await gameUI.character_selection_prompt(pruned_selection)
	await add_balcony_character(newCharacter)

func add_balcony_character(character:GlobalEnums.BalconyCharacters) -> void:
	var loc:GlobalEnums.BalconyLocation
	if not balconyCharacters.has(GlobalEnums.BalconyLocation.TOP):
		loc = GlobalEnums.BalconyLocation.TOP
	elif not balconyCharacters.has(GlobalEnums.BalconyLocation.MID):
		loc = GlobalEnums.BalconyLocation.MID
	elif not balconyCharacters.has(GlobalEnums.BalconyLocation.BOT):
		loc = GlobalEnums.BalconyLocation.BOT
	
	if loc == null:
		print("player_handler: all balcony slots filled already")
		return
	
	balconyCharacters[loc] = characterNameDict.get_character_script(character).new()
	balconyCharactersEnum[loc] = character
	gameUI.set_balcony_character(loc, character)
	update_spell_buttons(loc)
	
	# special interaction
	if character == GlobalEnums.BalconyCharacters.AIR_STREAM:
		await TimelineManager.start_timeline(TimelineManager.Timelines.MANGOES)
		GlobalAudioPlayer.splatSound.emit()
		gameUI.activate_hoard_mangoes()
		await gameUI.hoard_open_close_popup()

func select_character_upgrade(waveNumber:int) -> void:
	var spellSelection:Array[Array]
	var spellColor:Array[Color]
	var characterLoc:Array[GlobalEnums.BalconyLocation]
	# get all possible spell upgrades from each character
	for loc:GlobalEnums.BalconyLocation in balconyCharacters:
		var character = balconyCharacters[loc]
		var possibleUpgrades:Array[Array] = character.get_possible_spell_upgrades(waveNumber)
		var tempColor:Array[Color]
		tempColor.resize(possibleUpgrades.size())
		tempColor.fill(character.color)
		var tempLoc:Array[GlobalEnums.BalconyLocation]
		tempLoc.resize(possibleUpgrades.size())
		tempLoc.fill(loc)
		
		spellSelection.append_array(possibleUpgrades)
		spellColor.append_array(tempColor)
		characterLoc.append_array(tempLoc)
	
	# reduce list to 3 or less
	while spellSelection.size() > 3:
		var index:int = randi()%spellSelection.size()
		spellSelection.pop_at(index)
		spellColor.pop_at(index)
		characterLoc.pop_at(index)
	
	if spellSelection.is_empty():
		return
	
	# prompt for selection
	var resultIndex:int = await gameUI.character_upgrade_prompt(spellColor, spellSelection, false)
	var chosenCharacter:Character = balconyCharacters[characterLoc[resultIndex]]
	
	var spellSlot:int
	if chosenCharacter.numCurrentSpells >= 3:
		print("full on spells")
		# if full on spells, select a spell to replace
		var currentSpells:Array[Array] = chosenCharacter.get_current_spell_details()
		var tempColor:Array[Color]
		tempColor.resize(currentSpells.size())
		tempColor.fill(chosenCharacter.color)
		
		await get_tree().process_frame
		spellSlot = await gameUI.character_upgrade_prompt(tempColor, currentSpells, true)
		
	else:
		spellSlot = chosenCharacter.numCurrentSpells
	
	chosenCharacter.change_current_spell(spellSlot, spellSelection[resultIndex][0])
	update_spell_buttons(characterLoc[resultIndex])

func update_all_spell_buttons() -> void:
	print("update all spell buttons")
	update_spell_buttons(GlobalEnums.BalconyLocation.TOP)
	update_spell_buttons(GlobalEnums.BalconyLocation.MID)
	update_spell_buttons(GlobalEnums.BalconyLocation.BOT)

func update_spell_buttons(loc:GlobalEnums.BalconyLocation) -> void:
	if balconyCharacters.has(loc):
		var character:Character = balconyCharacters[loc]
		if bonusActive:
			gameUI.set_spell_buttons(loc, character.color, character.get_current_spell_details(), bonusMultiplier)
		else:
			gameUI.set_spell_buttons(loc, character.color, character.get_current_spell_details(), 1)
	else:
		gameUI.set_spell_buttons(loc, Color.GRAY, [], 1)

# signals
func _on_start_turn() -> void:
	update_all_spell_buttons()
	gameUI.enable_all_spell_buttons()

func _on_bonus_multiplier_activate(bonusMulti:int) -> void:
	bonusActive = true
	bonusMultiplier = bonusMulti
	update_all_spell_buttons()

func _on_applier_spawner_button_pressed(loc:GlobalEnums.BalconyLocation, spellIndex:int) -> void:
	var character:Character = balconyCharacters[loc]
	var currentSpells:Array[Array] = character.get_current_spell_details()
	# spellName:String, applier: waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
	var targetSpell:Array = currentSpells[spellIndex]
	var applierArea:Array[Vector2i]
	applierArea.assign(targetSpell[2])
	var multiplier:int = targetSpell[3]
	
	# account for potential bonus
	if bonusActive:
		multiplier = multiplier * bonusMultiplier
		bonusActive = false
		update_all_spell_buttons()
	
	# area:Array[Vector2i], ele:String, multi:int
	GlobalSignalBus.spawnApplierGroup.emit(applierArea, character.element, multiplier, loc, spellIndex)
	
	gameUI.disable_spell_button(loc, spellIndex)
	var isPlaced:bool
	var signalLoc:GlobalEnums.BalconyLocation = loc
	var signalSpellIndex:int = -1
	while signalLoc != loc or signalSpellIndex != spellIndex:
		var info:Array[Variant] = await GlobalSignalBus.placedApplierGroup
		isPlaced = info[0]
		signalLoc = info[1]
		signalSpellIndex = info[2]
	
	if not isPlaced:
		gameUI.enable_spell_button(loc, spellIndex)
		bonusActive = true
		update_all_spell_buttons()
