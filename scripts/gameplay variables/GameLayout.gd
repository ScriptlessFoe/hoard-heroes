extends Node
class_name GameLayout

enum GameEventMarkers {
	WAVE_END, # null: indicate wave end
	GAME_END, # null: indicate game end
	SPAWN_ENEMY, # Dictionary[String, Varient]: "value":int - number of enemies to spawn, "type":GlobalEnums.EnemyType - type of enemy to spawn, can also be random
												# Can also include "value2", "type2", "value3", "type3" if multiple types are wanted
	NEW_CHAR, # null: allow the player to select a new character out of 3 options
	CHAR_UPGRADE, # int: allow player to upgrade their current character(s) out of 3 options, int as the number of upgrade selections
	START_TIMELINE # TimelineManager.Timeline: starts a Dialogic cutscene defined in TimelineManager, takes priority over all else
}

@export var layoutData:Array[Array] = [[]]
var finalWave:int:
	get:
		return layoutData.size() - 1

@export var startingCharacterNum:int
@export var startingCharacterOptions:Array[GlobalEnums.BalconyCharacters]
@export var totalCharacterOptions:Array[GlobalEnums.BalconyCharacters]

@export var startingCutscene:TimelineManager.Timelines
@export var endingCutscene:TimelineManager.Timelines

@export var playfieldRows:int
@export var playfieldCols:int

func _init() -> void:
	# layout data is formatted as a nested/2d array. Each inner array represents a single wave, containing information for each turn in a Dictionary
	# full datatype: Array[Array[Dictionary[GameEventMarkers, Variant]]]
	# below is a sample layout with 3 waves, each with 5 turns containing enemy spawn information
	layoutData = [
		[ # wave 0 (a setup wave if you want to do anything fancy, this is usually skipped. turns are progressed automatically, without hitting end turn)
			{GameEventMarkers.WAVE_END:null, GameEventMarkers.START_TIMELINE:TimelineManager.Timelines.REHEARSAL_1_A} # this flag instantly ends the wave and moves onto turn 0 of the next wave
		],
		[ # wave 1 
			{GameEventMarkers.SPAWN_ENEMY:{"value":2, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{}, # turn 2
			{GameEventMarkers.CHAR_UPGRADE:1}, # turn 3
			{}, # turn 4
			{GameEventMarkers.WAVE_END:null}, # turn 5
		],
		[ # wave 2
			{GameEventMarkers.SPAWN_ENEMY:{"value":2, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.NEW_CHAR:null}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.CHAR_UPGRADE:1}, # turn 2
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.TOUGH}}, # turn 3
			{}, # turn 4
			{GameEventMarkers.WAVE_END:null}, # turn 5
		],
		[ # wave 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":2, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:2}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.FAST}}, # turn 2
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.RANDOM}}, # turn 3
			{}, # turn 4
			{GameEventMarkers.GAME_END:null}, # Signals the end of the layout data
		],
	]
	
	# set up character options for who and how many balcony characters the player can start with/obtain through the game
	startingCharacterNum = 2  # how many can the player select at the start of the game
	startingCharacterOptions = [  # which characters can the player select at the start of the game
		GlobalEnums.BalconyCharacters.FIRE_AERO, 
		GlobalEnums.BalconyCharacters.EARTH_FLICKER,
		GlobalEnums.BalconyCharacters.LIGHTNING_KRIOS,
		GlobalEnums.BalconyCharacters.WATER_SHRIMP,
		GlobalEnums.BalconyCharacters.AIR_STREAM,
		GlobalEnums.BalconyCharacters.COLD_PENGUIN
		]
	totalCharacterOptions = [  # which characters can join the balcony characters throughout the game
		GlobalEnums.BalconyCharacters.FIRE_AERO, 
		GlobalEnums.BalconyCharacters.EARTH_FLICKER,
		GlobalEnums.BalconyCharacters.LIGHTNING_KRIOS,
		GlobalEnums.BalconyCharacters.WATER_SHRIMP,
		GlobalEnums.BalconyCharacters.AIR_STREAM,
		GlobalEnums.BalconyCharacters.COLD_PENGUIN
	]
	
	# define a cutscene to be played before starting character selection
	startingCutscene = TimelineManager.Timelines.TEST_TIMELINE
	# define a cutscene to be played after game winning state
	endingCutscene = TimelineManager.Timelines.TEST_TIMELINE
	
	# set the size of the playfield (max is 5 rows and 9 columns)
	playfieldRows = 5
	playfieldCols = 9

func get_wave_info(waveNumber:int) -> Array[Dictionary]:
	if waveNumber > finalWave:
		return []
	
	return layoutData[waveNumber]

func get_turn_info(waveNumber:int, turnNumber:int) -> Dictionary:
	if waveNumber > finalWave:
		return {}
	if turnNumber > _get_final_turn(waveNumber):
		return {}
	
	return layoutData[waveNumber][turnNumber]

func _get_final_turn(waveNumber:int) -> int:
	return layoutData[waveNumber].size() - 1
