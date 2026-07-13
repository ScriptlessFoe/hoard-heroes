extends Character
class_name CharacterColdPenguin

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.COLD_PENGUIN
	element = "cold"
	color = Color.MEDIUM_SLATE_BLUE
	
	startSpell = "Basic Cold"
	fullSpellList = {
		"Basic Cold" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		],
		"Chill" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2(1,0)],
			2
		],
		"Fridge" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(0,1), Vector2i(1,1)],
			1
		],
	}
	
	init_currentSpellList()
