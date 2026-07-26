extends Node
class_name EnemyGenerator

@export var enemyScenes:Array[PackedScene]

var enemies:Dictionary[int, EnemyNode] = {}
var enemyLocations:Dictionary[Vector2i, int]
var enemyCount: int:
	get:
		return enemies.size()
var unusedIds:Array[int]
var enemyDeletionQueue:Array[int]
var queueEnemyDeletion:bool:
	get:
		return not enemyDeletionQueue.is_empty()

func init_enemy_gen() -> void:
	pass

func spawn_enemies(spawnLocations:Array[Vector2i], spawnAmount:int, enemyType:GlobalEnums.EnemyType) -> Array[Vector2i]:
	var newEnemyLocations:Array[Vector2i]
	if spawnAmount > spawnLocations.size(): # currently truncates the enemy spawns if too many
		spawnAmount = spawnLocations.size()
	
	for _i in range(spawnAmount):
		var randomIndex:int = randi() % spawnLocations.size()
		var randomLocation:Vector2i = spawnLocations.pop_at(randomIndex)
		var newEnemy:EnemyNode
		if enemyType == GlobalEnums.EnemyType.RANDOM:
			newEnemy = enemyScenes[randi()%3].instantiate()
		else:
			newEnemy = enemyScenes[enemyType].instantiate()
		add_child(newEnemy)
		newEnemyLocations.append(randomLocation)
		
		if unusedIds.is_empty():
			newEnemy.init_enemy(enemyCount, randomLocation)
			enemies[newEnemy.identifer] = newEnemy
		else:
			newEnemy.init_enemy(unusedIds.pop_back(), randomLocation)
			enemies[newEnemy.identifer] = newEnemy
	
	update_enemy_locations()
	return newEnemyLocations

# returns false if enemy not found at location
func get_enemy_from_location(location:Vector2i) -> Variant:
	update_enemy_locations()
	if enemyLocations.has(location):
		return enemies[enemyLocations[location]]
	return false

func update_enemy_locations() -> void:
	enemyLocations.clear()
	for id:int in enemies:
		enemyLocations[enemies[id].location] = id

func resolve_enemies() -> void:
	await check_enemy_deaths() # check for straggling dead enemies just in case
	
	for id:int in enemies:
		enemies[id]._on_end_turn()
	
	await check_enemy_deaths()
	
	update_enemy_locations()

func check_enemy_deaths() -> void:
	if queueEnemyDeletion:
		await _delete_enemies()

func move_enemies(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> void:
	for id:int in enemies:
		enemies[id].perform_step(playfieldOccupation)
	
	update_enemy_locations()

func _delete_enemies() -> void:
	for id:int in enemyDeletionQueue:
		if enemies.has(id):
			#animate death first
			var enemy:EnemyNode = enemies[id]
			await enemy.animate_death()
			
			enemies.erase(id)
			unusedIds.append(id)
	
	enemyDeletionQueue.clear()
	update_enemy_locations()

# signals
func _on_enemy_death(id:int):
	enemyDeletionQueue.push_back(id)

func _on_enemy_reached_hoard(id:int) -> void:
	enemyDeletionQueue.push_back(id)
