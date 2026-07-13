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
	}
	
	init_currentSpellList()
