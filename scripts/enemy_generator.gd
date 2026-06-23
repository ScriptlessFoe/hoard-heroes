extends Node
class_name EnemyGenerator

@export var enemyScenes:Array[PackedScene]

var endTurnSignal:Signal

func init_enemy_gen(endTurnS:Signal) -> void:
	endTurnSignal = endTurnS

func spawn_enemies(spawnLocations:Array[Vector2i], spawnAmount:int) -> Array[EnemyNode]:
	var enemies:Array[EnemyNode]
	if spawnAmount > spawnLocations.size():
		spawnAmount = spawnLocations.size()
	
	for _i in range(spawnAmount):
		var randomIndex:int = randi() % spawnLocations.size()
		var randomLocation:Vector2i = spawnLocations.pop_at(randomIndex)
		var newEnemy:EnemyNode = enemyScenes[0].instantiate()
		add_child(newEnemy)
		newEnemy.init_enemy(randomLocation)
		endTurnSignal.connect(newEnemy._on_end_turn)
		enemies.append(newEnemy)
	
	return enemies
