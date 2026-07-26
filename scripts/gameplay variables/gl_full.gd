extends GameLayout
class_name GameLayout_Full

#enum GameEventMarkers {
	#WAVE_END, # null: indicate wave end
	#GAME_END, # null: indicate game end
	#SPAWN_ENEMY, # Dictionary[String, Varient]: "value":int - number of enemies to spawn, "type":GlobalEnums.EnemyType - type of enemy to spawn, can also be random
												# Can also include "value2", "type2", "value3", "type3" if multiple types are wanted
	#NEW_CHAR, # null: allow the player to select a new character out of 3 options
	#CHAR_UPGRADE, # int: allow player to upgrade their current character(s) out of 3 options, int as the number of upgrade selections
	#START_TIMELINE # TimelineManager.Timeline: starts a Dialogic cutscene defined in TimelineManager, takes priority over all else
#}

func _init() -> void:
	# layout data is formatted as a nested/2d array. Each inner array represents a single wave, containing information for each turn in a Dictionary
	# full datatype: Array[Array[Dictionary[GameEventMarkers, Variant]]]
	# below is a sample layout with 3 waves, each with 5 turns containing enemy spawn information
	layoutData = [
		[ # wave 0 (a setup wave if you want to do anything fancy, this is usually skipped. turns are progressed automatically, without hitting end turn)
			{GameEventMarkers.WAVE_END:null} # this flag instantly ends the wave and moves onto turn 0 of the next wave
		],
		[ # wave 1 - 2 character, 2 upgrades, slow start
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:2}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.TOUGH}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.FAST}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.WAVE_END:null}, # turn 10
		],
		[ # wave 2 - 1 upgrade
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:1}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.WAVE_END:null}, # turn 10
		],
		[ # wave 3 - 1 upgrade
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:1}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.WAVE_END:null}, # turn 10
		],
		[ # wave 4 - 1 upgrade
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:1}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.WAVE_END:null}, # turn 10
		],
		[ # wave 5 - 1 upgrade
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:1, GameEventMarkers.NEW_CHAR:null}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.WAVE_END:null}, # turn 10
		],
		[ # wave 6 - 1 upgrade
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:1}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.WAVE_END:null}, # turn 10
		],
		[ # wave 7 - 1 upgrade
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:1}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.WAVE_END:null}, # turn 10
		],
		[ # wave 8 - 1 upgrade
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:1}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.WAVE_END:null}, # turn 10
		],
		[ # wave 9 - 1 upgrade
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:1}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.WAVE_END:null}, # turn 10
		],
		[ # wave 10 - 1 upgrade
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}, GameEventMarkers.CHAR_UPGRADE:1}, # turn 0 (this occurs before player's first turn)
			{}, # turn 1
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 2
			{}, # turn 3
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 4
			{}, # turn 5
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 6
			{}, # turn 7
			{GameEventMarkers.SPAWN_ENEMY:{"value":1, "type":GlobalEnums.EnemyType.NORMAL}}, # turn 8
			{}, # turn 9
			{GameEventMarkers.GAME_END:null}, # turn 10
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
	startingCutscene = TimelineManager.Timelines.NULL
	# define a cutscene to be played after game winning state
	endingCutscene = TimelineManager.Timelines.NULL
	
	# set the size of the playfield (max is 5 rows and 9 columns)
	playfieldRows = 5
	playfieldCols = 9
