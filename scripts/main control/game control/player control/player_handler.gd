extends Node
class_name PlayerManager

@export var maxBalconyCharacters:int = 3

@onready var gameUI:GameUI = %"Game UI"

var characterNameDict:CharacterNameDict = CharacterNameDict.new()

var balconyCharacters:Dictionary[GlobalEnums.BalconyLocation, Character]
var balconyCharactersEnum:Dictionary[GlobalEnums.BalconyLocation, GlobalEnums.BalconyCharacters]

func _ready() -> void:
	pass

func init_player_manager(startCharacterNum:int, startCharacters:Array[GlobalEnums.BalconyCharacters]) -> void:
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
		return
	if not balconyCharacters.has(GlobalEnums.BalconyLocation.MID):
		balconyCharacters[GlobalEnums.BalconyLocation.MID] = characterNameDict.get_character_script(character).new()
		balconyCharactersEnum[GlobalEnums.BalconyLocation.MID] = character
		gameUI.set_balcony_character(GlobalEnums.BalconyLocation.MID, character)
		return
	if not balconyCharacters.has(GlobalEnums.BalconyLocation.BOT):
		balconyCharacters[GlobalEnums.BalconyLocation.BOT] = characterNameDict.get_character_script(character).new()
		balconyCharactersEnum[GlobalEnums.BalconyLocation.BOT] = character
		gameUI.set_balcony_character(GlobalEnums.BalconyLocation.BOT, character)
	print("player_handler: all balcony slots filled already")



# signals
func _on_end_wave(waveNumber:int) -> void:
	waveNumber = waveNumber
	pass

func _on_end_turn() -> void:
	pass
