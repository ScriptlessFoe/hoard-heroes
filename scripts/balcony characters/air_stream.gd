extends Character
class_name CharacterAirStream

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.AIR_STREAM
	element = "air"
	color = Color.LAVENDER
	
	startSpell = "Basic Air"
	fullSpellList = {
		"Basic Air" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		],
		"Breeze" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(-1,0), Vector2i(0,1), Vector2i(0,-1)],
			1
		],
		"Fan" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(-1,0), Vector2i(1,1), Vector2i(-1,-1)],
			1
		],
		"Whirlwind" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(1,1), Vector2i(-1,1), Vector2i(1,-1), Vector2i(-1,-1), Vector2i(2,1), Vector2i(-2,-1), Vector2i(-1,2), Vector2i(1,-2)],
			1
		],
		"Aerosol" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(2,0), Vector2i(-2,0), Vector2i(0,2), Vector2i(0,-2), Vector2i(2,2), Vector2i(-2,-2), Vector2i(-2,2), Vector2i(2,-2)],
			1
		],
		"Gale" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(-1,0), Vector2i(0,1), Vector2i(0,-1), 
			Vector2i(2,0), Vector2i(-2,0), Vector2i(0,2), Vector2i(0,-2),
			Vector2i(1,1), Vector2i(-1,1), Vector2i(-1,-1), Vector2i(1,-1)],
			1
		],
		"Tempest" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,0), Vector2i(2,2), Vector2i(1,2), Vector2i(2,1), 
			Vector2i(-2,2), Vector2i(-1,2), Vector2i(-2,1), 
			Vector2i(2,-2), Vector2i(1,-2), Vector2i(2,-1), 
			Vector2i(-2,-2), Vector2i(-1,-2), Vector2i(-2,-1)],
			1
		],
		"Tornado" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			7,
			[Vector2i(-1,-2), Vector2i(0,-2), Vector2i(1,-2),
			Vector2i(-2,-1), Vector2i(-1,-1), Vector2i(1,-1), Vector2i(2,-1),
			Vector2i(-2,0), Vector2i(2,0),
			Vector2i(-2,1), Vector2i(-1,1), Vector2i(1,1), Vector2i(2,1),
			Vector2i(-1,2), Vector2i(0,2), Vector2i(1,2)],
			1
		],
		"Hurricane" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			9,
			[Vector2i(-2,-2), Vector2i(-1,-2), Vector2i(0,-2), Vector2i(1,-2), Vector2i(2,-2),
			Vector2i(-2,-1), Vector2i(-1,-1), Vector2i(0,-1), Vector2i(1,-1), Vector2i(2,-1),
			Vector2i(-2,0), Vector2i(-1,0), Vector2i(0,0), Vector2i(1,0), Vector2i(2,0),
			Vector2i(-2,1), Vector2i(-1,1), Vector2i(0,1), Vector2i(1,1), Vector2i(2,1),
			Vector2i(-2,2), Vector2i(-1,2), Vector2i(0,2), Vector2i(1,2), Vector2i(2,2)],
			1
		],
	}
	
	init_currentSpellList()
