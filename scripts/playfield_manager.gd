extends Node

@export var gridSpacing:int = 120

@onready var gridGenerator:GridGenerator = %"Grid Generator"
@onready var enemyGenerator:EnemyGenerator = %"Enemy Generator"
@onready var applierGroupGenerator:ApplierGroupGenerator = %"ApplierGroup Generator"
@onready var marker:Marker2D = %"Playfield Marker"

var position:
	get: 
		return marker.position
var globalActionSignal:Signal = GlobalSignalBus.globalActionRequest
var enemyDeathSignal:Signal = GlobalSignalBus.enemyDeathSignal
var enemyReachedHoardSignal:Signal = GlobalSignalBus.enemyReachedHoard
var endTurnSignal:Signal = GlobalSignalBus.endTurnSignal

var turnNumber:int
var playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]
var endZone:Array[Vector2i]

# initialization functions
func _ready() -> void:
	turnNumber = 0
	
	endTurnSignal.connect(_on_end_turn)
	globalActionSignal.connect(_on_global_action)
	enemyDeathSignal.connect(_on_enemy_death)
	enemyReachedHoardSignal.connect(_on_enemy_reached_hoard)
	
	gridGenerator.init_grid_gen(gridSpacing, position)
	enemyGenerator.init_enemy_gen()
	applierGroupGenerator.init_applier_gen(gridSpacing, position)
	
	playfieldOccupation = gridGenerator.generate_playgrid()
	endZone = gridGenerator.pick_end_zone()

# general functions
func spawn_new_enemies(numEnemies:int) -> void:
	var spawnLocations:Array[Vector2i] = gridGenerator.pick_spawn_locations(playfieldOccupation)
	if spawnLocations.size() == 0:
		print("no space for enemies to spawn")
		return
	var newEnemyLocations:Array[Vector2i] = enemyGenerator.spawn_enemies_random(spawnLocations, numEnemies)
	for enemyLoc:Vector2i in newEnemyLocations:
		playfieldOccupation[enemyLoc] = GlobalEnums.Occupation.ENEMY

func propagate_action_enemy(location:Vector2i, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	var res = enemyGenerator.get_enemy_from_location(location)
	if res is not EnemyNode:
		return
	var enemy:EnemyNode = res
	
	enemy._on_action_event(GlobalEnums.Target.PARENT, type, tags)

func propagate_action_tile(location:Vector2i, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	if not gridGenerator.playfield.has(location):
		return
	var tile:TileNode = gridGenerator.playfield[location]
	
	tile._on_action_event(GlobalEnums.Target.PARENT, type, tags)

func update_enemy_visual_positions() -> void:
	for id:int in enemyGenerator.enemies:
		var enemy = enemyGenerator.enemies[id]
		var enemyLoc:Vector2i = enemy.location
		enemy.position = Vector2(enemyLoc.x*gridSpacing, enemyLoc.y*gridSpacing) + position

func check_end_zone() -> void:
	for tile:Vector2i in endZone:
		if playfieldOccupation[tile] == GlobalEnums.Occupation.ENEMY:
			var enemy:EnemyNode = enemyGenerator.get_enemy_from_location(tile)
			enemy.isInEndZone = true

# signal functions
func _on_end_turn() -> void:
	enemyGenerator.resolve_enemies(playfieldOccupation)
	gridGenerator.resolve_playfield()
	
	check_end_zone()
	
	if turnNumber % 5 == 0:
		spawn_new_enemies(2)
	
	update_enemy_visual_positions()
	turnNumber += 1

func _on_global_action(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	if not tags.has("location"): 
		print("missing location:Vector2i tag: ", tags)
		return
	var originLoc:Vector2i = tags["location"]
	
	if type == GlobalEnums.Type.MOVE:
		tags["occupation"] = playfieldOccupation
	
	match target:
		GlobalEnums.Target.ENEMY:
			propagate_action_enemy(originLoc, type, tags)
		GlobalEnums.Target.TILE:
			propagate_action_tile(originLoc, type, tags)
		GlobalEnums.Target.AREA:
			if not tags.has("area"): 
				print("missing area:Array[Vector2i] tag: ", tags)
				return
			var area:Array[Vector2i] = tags["area"]
			for offset:Vector2i in area:
				var location = originLoc + offset
				if not playfieldOccupation.has(location):
					continue
				
				var occupation:GlobalEnums.Occupation = playfieldOccupation[location]
				match occupation:
					GlobalEnums.Occupation.ENEMY:
						propagate_action_enemy(location, type, tags)
					_:
						propagate_action_tile(location, type, tags)

func _on_enemy_death(id:int):
	playfieldOccupation[enemyGenerator.enemies[id].location] = GlobalEnums.Occupation.EMPTY
	enemyGenerator._on_enemy_death(id)

func _on_enemy_reached_hoard(id:int):
	playfieldOccupation[enemyGenerator.enemies[id].location] = GlobalEnums.Occupation.EMPTY
	enemyGenerator._on_enemy_reached_hoard(id)
