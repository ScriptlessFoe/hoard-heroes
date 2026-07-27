extends Character
class_name CharacterColdPenguin

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.COLD_PENGUIN
	element = "cold"
	color = Color.MEDIUM_SLATE_BLUE
	
	startSpell = "Basic Cold"
	fullSpellList = {
		"Basic Cold" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		],
		"Chill" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2(1,0)],
			2
		],
		"Fridge" : [ 
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(0,1), Vector2i(1,1)],
			1
		],
		"Snowfall" : [
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(1,0), Vector2i(0,1), Vector2i(1,1), Vector2i(-1,0), Vector2i(0,-1), Vector2i(-1,-1), Vector2i(1,-1), Vector2i(-1,1)],
			1
		],
		"Icicle" :[
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			3,
			[Vector2i(0,0), Vector2i(0,1)],
			4
		],
		"Freezer" :[
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(0,1), Vector2i(1,1)],
			3
		],
		"Cold Front" :[
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			5,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(0,1), Vector2i(1,1), Vector2i(-1,0), Vector2i(-1,1),],
			2
		],
		"Ice Cube" :[
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			7,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(0,1), Vector2i(1,1), Vector2i(-1,0), Vector2i(0,-1), Vector2i(-1,-1), Vector2i(1,-1), Vector2i(-1,1)],
			2
		],
		"Blizzard" : [
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			9,
			[Vector2i(0,0), Vector2i(1,0), Vector2i(0,1), Vector2i(1,1), Vector2i(0,-1), Vector2i(1,-1),],
			5
		]
	}
	
	init_currentSpellList()
