extends Character
class_name CharacterFireAero

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.FIRE_AERO
	element = "fire"
	color = Color.RED
	
	startSpell = "Basic Fire"
	fullSpellList = {
		"Basic Fire" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		],
		"Flame" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			3
		],
		"Heatwave" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(0,-1), Vector2i(0,1)],
			1
		],
		"Scorch" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(-1,0), Vector2i(1,0)],
			4
		],
		"Pyre" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(-1,0), Vector2i(1,0), Vector2i(0,-1)],
			3
		],
		"Incinerate" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,-1), Vector2i(0,1)],
			6
		],
		"Blaze" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,0), Vector2i(0,1), Vector2i(-1,0)],
			4
		],
		"Spotlight" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			7,
			[Vector2i(0,0)],
			15
		],
		"Volcano" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			9,
			[Vector2i(0,0), Vector2i(0,-1), Vector2i(0,1),
			Vector2i(1,0), Vector2i(1,-1), Vector2i(1,1),
			Vector2i(-1,0), Vector2i(-1,-1), Vector2i(-1,1)],
			4
		],
	}
	
	init_currentSpellList()
