extends Character
class_name CharacterWaterShrimp

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.WATER_SHRIMP
	element = "water"
	color = Color.BLUE
	
	startSpell = "Basic Water"
	fullSpellList = {
		"Basic Water" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		],
		"Splash" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(0,-1), Vector2i(1,0)],
			1
		],
		"Spray" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(0,-1)],
			2
		],
		"Pour" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(0,1), Vector2i(0,2), Vector2i(-1,2)],
			2
		],
		"Bathe" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(0,-1), Vector2i(0,1)],
			3
		],
		"Jet" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,0), Vector2i(0,1), Vector2i(0,2), Vector2i(1,0), Vector2i(2,0), Vector2i(1,1)],
			2
		],
		"Powerwash" : [
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,0), Vector2i(0,1), Vector2i(1,-1), Vector2i(1,-2)],
			3
		],
		"River" : [
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			7,
			[Vector2i(0,0), Vector2i(0,1), Vector2i(0,-1), Vector2i(0,-2)],
			4
		],
		"Waterfall" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			9,
			[Vector2i(0,0), Vector2i(0,-1), Vector2i(0,-2), Vector2i(0,1), Vector2i(0,2), Vector2i(1,0), Vector2i(1,-1), Vector2i(1,-2), Vector2i(1,1), Vector2i(1,2)],
			3
		],
	}
	
	init_currentSpellList()
