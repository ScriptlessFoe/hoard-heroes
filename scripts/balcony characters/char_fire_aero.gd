extends Character
class_name CharacterFireAero

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.FIRE_AERO
	element = "fire"
	color = Color.DARK_RED
	
	startSpell = "Basic Fire"
	fullSpellList = {
		"Basic Fire" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		],
		"Stronger Flame" : [ 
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
	}
	
	init_currentSpellList()
