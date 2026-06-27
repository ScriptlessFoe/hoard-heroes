extends Node

@export var gridSpacing:int = 120

@onready var gridGenerator:GridGenerator = %"Grid Generator"
@onready var enemyGenerator:EnemyGenerator = %"Enemy Generator"
@onready var marker:Marker2D = %"Playfield Marker"
@onready var endTurnButton:Button = %"End turn button"

var position:
	get: 
		return marker.position

var endTurnSignal:Signal
var turnNumber:int
var playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]

# initialization functions
func _ready() -> void:
	endTurnSignal = endTurnButton.pressed
	turnNumber = 0
	
	endTurnSignal.connect(_on_end_turn)
	
	gridGenerator.init_grid_gen(gridSpacing, position)
	enemyGenerator.init_enemy_gen()
	
	playfieldOccupation = gridGenerator.generate_playgrid()

# general functions
func spawn_new_enemies(numEnemies:int) -> void:
	var spawnLocations:Array[Vector2i] = gridGenerator.pick_spawn_locations(playfieldOccupation)
	if spawnLocations.size() == 0:
		print("no space for enemies to spawn")
		return
	var newEnemyLocations:Array[Vector2i] = enemyGenerator.spawn_enemies_random(spawnLocations, numEnemies)
	for enemyLoc:Vector2i in newEnemyLocations:
		playfieldOccupation[enemyLoc] = GlobalEnums.Occupation.ENEMY

func update_enemy_visual_positions():
	for id:int in enemyGenerator.enemies:
		var enemy = enemyGenerator.enemies[id]
		var enemyLoc:Vector2i = enemy.location
		enemy.position = Vector2(enemyLoc.x*gridSpacing, enemyLoc.y*gridSpacing) + position

# signal functions
func _on_end_turn() -> void:
	enemyGenerator.resolve_enemies(playfieldOccupation)
	gridGenerator.resolve_playfield()
	
	if turnNumber % 5 == 0:
		spawn_new_enemies(3)
	
	update_enemy_visual_positions()
	turnNumber += 1
