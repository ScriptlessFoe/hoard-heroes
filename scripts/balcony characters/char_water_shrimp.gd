extends Character
class_name CharacterWaterShrimp

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.WATER_SHRIMP
	element = "water"
	color = Color.MEDIUM_BLUE
	
	startSpell = "Basic Water"
	fullSpellList = {
		"Basic Water" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		],
		"Wash Away" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(0,-1), Vector2i(0,1), Vector2i(1,0)],
			1
		],
		"Spray" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(0,-1)],
			2
		],
	}
	
	init_currentSpellList()
