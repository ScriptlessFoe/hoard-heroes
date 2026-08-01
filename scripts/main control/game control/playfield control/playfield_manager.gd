extends Node
class_name PlayfieldManager

@export var gridSpacing:int = 120
@export var enemyTweenDuration:float = 0.4

@onready var gridGenerator:GridGenerator = %"Grid Generator"
@onready var enemyGenerator:EnemyGenerator = %"Enemy Generator"
@onready var applierGroupGenerator:ApplierGroupGenerator = %"ApplierGroup Generator"
@onready var marker:Marker2D = %"Playfield Marker"

@onready var gameUI:GameUI = %"Game UI"

var position:
	get: 
		return marker.position
var playfieldActionSignal:Signal = GlobalSignalBus.playfieldActionRequest
var enemyDeathSignal:Signal = GlobalSignalBus.enemyDeathSignal
var enemyReachedHoardSignal:Signal = GlobalSignalBus.enemyReachedHoard
var recoverHoardSignal:Signal = GlobalSignalBus.recoverHoard

var playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]
var endZone:Array[Vector2i]

var playfieldActionQueue:Array[Array]
var enemySpawnQueue:Array[GlobalEnums.EnemyType]

var hoardChange:bool = false
var layoutOver:bool = false

# initialization functions
func _ready() -> void:
	playfieldActionSignal.connect(_on_playfield_action)
	enemyDeathSignal.connect(_on_enemy_death)
	enemyReachedHoardSignal.connect(_on_enemy_reached_hoard)

func init_playfield(gridRows:int, gridCols:int) -> Array[Vector2i]:
	gridGenerator.init_grid_gen(gridSpacing, position)
	enemyGenerator.init_enemy_gen()
	applierGroupGenerator.init_applier_gen(gridSpacing, position)
	
	playfieldOccupation = gridGenerator.generate_playgrid(gridRows, gridCols)
	endZone = gridGenerator.pick_end_zone()
	
	var playArea:Array[Vector2i] = playfieldOccupation.keys()
	return playArea

# general functions
func spawn_new_enemies(numEnemies:int, enemyType:GlobalEnums.EnemyType) -> void:
	var spawnLocations:Array[Vector2i] = gridGenerator.pick_spawn_locations(playfieldOccupation)
	if spawnLocations.size() < numEnemies: 
		print("not enough space for enemies to spawn")
		await add_enemy_queue(enemyType, numEnemies-spawnLocations.size())
		numEnemies = spawnLocations.size()
		if numEnemies == 0:
			return
	var newEnemyLocations:Array[Vector2i] = enemyGenerator.spawn_enemies(spawnLocations, numEnemies, enemyType)
	for enemyLoc:Vector2i in newEnemyLocations:
		playfieldOccupation[enemyLoc] = GlobalEnums.Occupation.ENEMY
	await update_enemy_visual_positions()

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
	var groupTween:Tween
	var isAnimating:bool = false
	
	for id:int in enemyGenerator.enemies:
		var enemy = enemyGenerator.enemies[id]
		var enemyLoc:Vector2i = enemy.location
		var newPosition = Vector2(enemyLoc.x*gridSpacing, enemyLoc.y*gridSpacing) + position
		
		# is enemy is not moving, skip
		if newPosition == enemy.position:
			continue
		
		# at least one enemy is moving, create tween
		if isAnimating == false:
			groupTween = create_tween().set_parallel(true)
			isAnimating = true
		
		# if enemy just spawned, move them behind the right side curtain
		if enemy.position == Vector2(0,0):
			enemy.position = Vector2(1920, 540)
		
		# animate movement
		groupTween.tween_property(enemy, "position", newPosition, enemyTweenDuration)\
			.from(enemy.position)\
			.set_trans(Tween.TRANS_CUBIC)\
			.set_ease(Tween.EASE_IN_OUT)
	
	# wait for all enemies to finish animating
	if isAnimating:
		await groupTween.finished

func check_end_zone() -> void:
	for tile:Vector2i in endZone:
		if playfieldOccupation[tile] == GlobalEnums.Occupation.ENEMY:
			var enemy:EnemyNode = enemyGenerator.get_enemy_from_location(tile)
			enemy.isInEndZone = true

func check_remaining_enemies() -> void:
	if not layoutOver:
		return
	if is_queued_for_deletion():
		return
	if enemyGenerator.enemyCount == 0:
		GlobalSignalBus.endGameSignal.emit(true)

func resolve_playfield_action_queue() -> void:
	for action:Array in playfieldActionQueue:
		var target:GlobalEnums.Target = action[0]
		var type:GlobalEnums.Type = action[1]
		var tags:Dictionary[String, Variant]
		tags.assign(action[2])
		
		perform_playfield_action(target, type, tags)
	
	playfieldActionQueue.clear()

func perform_playfield_action(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	if not tags.has("location"): 
		print("missing location:Vector2i tag: ", tags)
		return
	var originLoc:Vector2i = tags["location"]
	
	# movement actions require occupation for validating movement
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
			var area:Array[Vector2i]
			area.assign(tags["area"])
			
			# sort move area so that effects only impact enemies once
			if type == GlobalEnums.Type.MOVE and tags.has("value"):
				var offset:Vector2i = tags["value"] as Vector2i
				# moving backwards - sort from back to front
				if offset.x > 0:
					area.sort_custom(gridGenerator.sort_vectors_row_reverse)
				else: # moving forwards - sort from front to back
					area.sort_custom(gridGenerator.sort_vectors_row)
			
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

func add_enemy_queue(enemyType:GlobalEnums.EnemyType, count:int) -> void:
	for _i in range(count):
		enemySpawnQueue.append(enemyType)
		await gameUI.add_enemy_queue_panel(enemyType)

func resolve_spawn_queue() -> void:
	var spawnLocations:Array[Vector2i] = gridGenerator.pick_spawn_locations(playfieldOccupation)
	print("resolve_spawn_queue: size:", str(spawnLocations.size()))
	for _i in range(spawnLocations.size()):
		print("resolve_spawn_queue: i:", str(_i))
		if enemySpawnQueue.size() == 0:
			gameUI.clear_enemy_queue_panels()
			break
		print("resolve_spawn_queue: awaiting spawn")
		await spawn_new_enemies(1, enemySpawnQueue.pop_front())
		print("resolve_spawn_queue: awaiting pop enemy queue panel")
		await gameUI.pop_enemy_queue_panel()

func check_hoard_change() -> void:
	if hoardChange:
		await gameUI.hoard_open_close_popup()
		hoardChange = false

# signal functions
func _on_end_turn() -> void:
	applierGroupGenerator._on_end_turn()
	
	print("playfield_manger: awaiting resolve enemies")
	await enemyGenerator.resolve_enemies()
	gridGenerator.resolve_playfield(playfieldOccupation)
	
	resolve_playfield_action_queue()
	print("playfield_manger: awaiting check enemy deaths")
	await enemyGenerator.check_enemy_deaths()
	
	print("playfield_manger: awaiting update enemy visual positions")
	await update_enemy_visual_positions()
	
	enemyGenerator.move_enemies(playfieldOccupation)
	check_hoard_change()
	
	check_end_zone()
	check_remaining_enemies()
	
	print("playfield_manger: awaiting resolve spawn queue")
	await resolve_spawn_queue()
	
	print("playfield_manger: awaiting update enemy visual positions 2")
	await update_enemy_visual_positions()
	

func _on_playfield_action(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	print("action event: target: ", target, " type: ", type, " tags: ", tags)
	if tags.has("delayed"): 
		playfieldActionQueue.append([target, type, tags])
	else:
		perform_playfield_action(target, type, tags)

func _on_enemy_death(id:int):
	playfieldOccupation[enemyGenerator.enemies[id].location] = GlobalEnums.Occupation.EMPTY
	enemyGenerator._on_enemy_death(id)

func _on_enemy_reached_hoard(id:int):
	playfieldOccupation[enemyGenerator.enemies[id].location] = GlobalEnums.Occupation.EMPTY
	enemyGenerator._on_enemy_reached_hoard(id)
	hoardChange = true
