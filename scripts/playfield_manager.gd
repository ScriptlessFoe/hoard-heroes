extends Node

@export var gridSpacing:int = 120

@onready var gridGenerator:GridGenerator = %"Grid Generator"
@onready var enemyGenerator:EnemyGenerator = %"Enemy Generator"
@onready var marker:Marker2D = %"Playfield Marker"
@onready var endTurnButton:Button = %"End turn button"

var position:
	get: 
		return marker.position
enum Occuption {EMPTY, ENEMY, OBJECT}

var endTurnSignal:Signal
var playfield:Dictionary[Vector2i, TileNode]
var playfieldOccuption:Dictionary[Vector2i, Occuption]
var spawnLocations:Array[Vector2i]
var enemies:Array[EnemyNode]
var turnNumber:int

# initialization functions
func _ready() -> void:
	endTurnSignal = endTurnButton.pressed
	turnNumber = 0
	
	endTurnSignal.connect(_on_end_turn)
	
	gridGenerator.init_grid_gen(gridSpacing, position)
	enemyGenerator.init_enemy_gen()
	generate_playgrid()

# general functions
func generate_playgrid() -> void:
	playfield = gridGenerator.make_default_grid()
	playfield.sort()
	playfieldOccuption = {}
	for key in playfield:
		playfieldOccuption[key] = Occuption.EMPTY

func pick_spawn_locations() -> void:
	spawnLocations.clear()
	var sortedKeys:Array[Vector2i] = playfield.keys()
	sortedKeys.sort_custom(sort_vectors_col)
	
	var currentCol:int = -1
	for key:Vector2i in sortedKeys:
		if key.x != currentCol:
			currentCol = key.x
			if playfieldOccuption[key] == Occuption.EMPTY:
				spawnLocations.append(key)

func spawn_new_enemies() -> void:
	pick_spawn_locations()
	if spawnLocations.size() == 0:
		print("no space for enemies to spawn")
		return
	var new_enemies:Array[EnemyNode] = enemyGenerator.spawn_enemies(spawnLocations, 1)
	for enemy:EnemyNode in new_enemies:
		var enemyLoc:Vector2i = enemy.location
		playfieldOccuption[enemyLoc] = Occuption.ENEMY
		enemy.position = Vector2(enemyLoc.x*gridSpacing, enemyLoc.y*gridSpacing) + position
	enemies.append_array(new_enemies)

func resolve_playfield() -> void:
	for tile:Vector2i in playfield:
		playfield[tile]._on_end_turn()
	pass

func resolve_enemies() -> void:
	for enemy:EnemyNode in enemies:
		enemy._on_end_turn()
	pass

# signal functions
func _on_end_turn() -> void:
	resolve_playfield()
	resolve_enemies()
	if turnNumber % 3 == 0:
		spawn_new_enemies()
	
	turnNumber += 1

# helper functions
func sort_vectors_row(a: Vector2i, b: Vector2i) -> bool:
	if a.y == b.y:
		return a.x < b.x
	return a.y < b.y

func sort_vectors_col(a: Vector2i, b: Vector2i) -> bool:
	if a.x == b.x:
		return a.y < b.y
	return a.x < b.x
