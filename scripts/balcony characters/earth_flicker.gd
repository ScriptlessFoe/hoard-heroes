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
			[Vector2i(0,0), Vector2i(1,0), Vector2i(-1,0)],
			1
		],
		"Mound" : [
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(-1,0), Vector2i(2,0), Vector2i(-2,0), 
			Vector2i(1,-1), Vector2i(0,-1), Vector2i(-1,-1)],
			1
		],
		"Dirt Fling" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(-1,0), Vector2i(1,-1)],
			2
		],
		"Mudslide" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(-1,-1), Vector2i(-2,-1)],
			3
		],
		"Quicksand" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(-1,0), Vector2i(1,-1), Vector2i(0,-1), Vector2i(-1,-1)],
			2
		],
		"Terraform" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			7,
			[Vector2i(-2,-1), Vector2i(2,-1),
			Vector2i(-2,0), Vector2i(-1,0), Vector2i(0,0), Vector2i(1,0), Vector2i(2,0),
			Vector2i(-2,1), Vector2i(2,1),],
			2
		],
		"Earthquake" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			9,
			[Vector2i(-2,-1), Vector2i(-1,-1), Vector2i(0,-1), Vector2i(1,-1), Vector2i(2,-1),
			Vector2i(-2,0), Vector2i(-1,0), Vector2i(0,0), Vector2i(1,0), Vector2i(2,0),
			Vector2i(-2,1), Vector2i(-1,1), Vector2i(0,1), Vector2i(1,1), Vector2i(2,1),],
			2
		],
	}
	
	init_currentSpellList()
