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
		"Flash" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(-1,1), Vector2i(1,-1), Vector2i(2,-2)],
			2
		],
		"Thunder" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,1), Vector2i(-1,-1), Vector2i(1,-1)],
			3
		],
		"Plasma Spray" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(-2,-1), Vector2i(2,-1),
			Vector2i(-1,0), Vector2i(1,0),
			Vector2i(-2,1), Vector2i(2,1)],
			2
		],
		"Static Charge" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,1), Vector2i(0,-1), Vector2i(1,0), Vector2i(-1,0)],
			3
		],
		"Electric Pulse" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			7,
			[Vector2i(0,0), Vector2i(1,1), Vector2i(1,-1), Vector2i(-1,1), Vector2i(-1,-1),
			Vector2i(2,2), Vector2i(2,-2), Vector2i(-2,2), Vector2i(-2,-2),],
			3
		],
		"Thunderstorm" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			9,
			[Vector2i(-2,-2), Vector2i(0,-2), Vector2i(2,-2),
			Vector2i(-1,-1), Vector2i(1,-1),
			Vector2i(-2,0), Vector2i(0,0), Vector2i(2,0),
			Vector2i(-1,1), Vector2i(1,1),
			Vector2i(-2,2), Vector2i(0,2), Vector2i(2,2)],
			3
		],
	}
	
	init_currentSpellList()
