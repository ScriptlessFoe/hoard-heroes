extends Character
class_name CharacterLightningKrios

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.LIGHTNING_KRIOS
	element = "lightning"
	color = Color.LIME_GREEN
	
	startSpell = "Basic Lightning"
	fullSpellList = {
		"Basic Lightning" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		],
		"Zap" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(1,1)],
			2
		],
		"Shock" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(1,-1), Vector2i(1,1)],
			1
		],
	}
	
	init_currentSpellList()
