extends Character
class_name CharacterEarthFlicker

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.EARTH_FLICKER
	element = "earth"
	color = Color.SANDY_BROWN
	
	startSpell = "Basic Earth"
	fullSpellList = {
		"Basic Earth" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		],
		"Dust" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(1,0)],
			2
		],
		"Track" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(1, 0), Vector2i(2,0)],
			1
		],
	}
	
	init_currentSpellList()
