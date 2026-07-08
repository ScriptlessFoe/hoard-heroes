extends Node
class_name PlayerManager

@export var maxBalconyCharacters:int = 3

@onready var gameUI:GameUI = %"Game UI"

var characterNameDict:CharacterNameDict = CharacterNameDict.new()

var balconyCharacters:Dictionary[GlobalEnums.BalconyLocation, Character]
var balconyCharactersEnum:Dictionary[GlobalEnums.BalconyLocation, GlobalEnums.BalconyCharacters]

func _ready() -> void:
	gameUI.applierSpawnButtonPressedBubbler.connect(_on_applier_spawner_button_pressed)

func init_player_manager(startCharacterNum:int, startCharacters:Array[GlobalEnums.BalconyCharacters]) -> void:
	update_all_spell_buttons()
	for i in range(startCharacterNum):
		select_balcony_character(startCharacters)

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
	add_balcony_character(newCharacter)

func add_balcony_character(character:GlobalEnums.BalconyCharacters) -> void:
	if not balconyCharacters.has(GlobalEnums.BalconyLocation.TOP):
		balconyCharacters[GlobalEnums.BalconyLocation.TOP] = characterNameDict.get_character_script(character).new()
		balconyCharactersEnum[GlobalEnums.BalconyLocation.TOP] = character
		gameUI.set_balcony_character(GlobalEnums.BalconyLocation.TOP, character)
		update_spell_buttons(GlobalEnums.BalconyLocation.TOP)
		return
	if not balconyCharacters.has(GlobalEnums.BalconyLocation.MID):
		balconyCharacters[GlobalEnums.BalconyLocation.MID] = characterNameDict.get_character_script(character).new()
		balconyCharactersEnum[GlobalEnums.BalconyLocation.MID] = character
		gameUI.set_balcony_character(GlobalEnums.BalconyLocation.MID, character)
		update_spell_buttons(GlobalEnums.BalconyLocation.MID)
		return
	if not balconyCharacters.has(GlobalEnums.BalconyLocation.BOT):
		balconyCharacters[GlobalEnums.BalconyLocation.BOT] = characterNameDict.get_character_script(character).new()
		balconyCharactersEnum[GlobalEnums.BalconyLocation.BOT] = character
		gameUI.set_balcony_character(GlobalEnums.BalconyLocation.BOT, character)
		update_spell_buttons(GlobalEnums.BalconyLocation.BOT)
	print("player_handler: all balcony slots filled already")

func select_character_upgrade() -> void:
	pass # TODO

func update_all_spell_buttons() -> void:
	update_spell_buttons(GlobalEnums.BalconyLocation.TOP)
	update_spell_buttons(GlobalEnums.BalconyLocation.MID)
	update_spell_buttons(GlobalEnums.BalconyLocation.BOT)

func update_spell_buttons(loc:GlobalEnums.BalconyLocation) -> void:
	if balconyCharacters.has(loc):
		var character:Character = balconyCharacters[loc]
		gameUI.set_spell_buttons(loc, character.color, character.get_current_spell_details())
	else:
		gameUI.set_spell_buttons(loc, Color.GRAY, [])

# signals
func _on_end_wave(waveNumber:int) -> void:
	waveNumber = waveNumber
	pass

func _on_end_turn() -> void:
	update_all_spell_buttons()
	pass

func _on_applier_spawner_button_pressed(loc:GlobalEnums.BalconyLocation, spellIndex:int) -> void:
	var character:Character = balconyCharacters[loc]
	var currentSpells:Array[Array] = character.get_current_spell_details()
	# spellName:String, applier: waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
	var targetSpell:Array = currentSpells[spellIndex]
	var applierArea:Array[Vector2i]
	applierArea.assign(targetSpell[2])
	var multiplier:int = targetSpell[3]
	
	# area:Array[Vector2i], ele:String, multi:int
	GlobalSignalBus.spawnApplierGroup.emit(applierArea, character.element, multiplier)
	
	var isPlaced:bool = await GlobalSignalBus.placedApplierGroup
	
	if isPlaced:
		gameUI.disable_spell_button(loc, spellIndex)
