extends Node
class_name GridGenerator

@export var maxGridEdgeSize:int = 10
@export var spawnRows:int = 5
@export var spawnCols:int = 9
@export var tileScene:PackedScene

var playfield:Dictionary[Vector2i, TileNode]

var tileSpacing:int
var position:Vector2

func init_grid_gen(gridSpacing:int, pos:Vector2) -> void:
	tileSpacing = gridSpacing
	position = pos

func pick_spawn_locations(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> Array[Vector2i]:
	var spawnLocations:Array[Vector2i]
	var sortedKeys:Array[Vector2i] = playfield.keys()
	sortedKeys.sort_custom(sort_vectors_row_reverse)
	
	# selects unoccupied tiles at the end of each row
	var currentRow:int = -50
	for key:Vector2i in sortedKeys:
		if key.y != currentRow:
			currentRow = key.y
			if playfieldOccupation[key] != GlobalEnums.Occupation.ENEMY:
				spawnLocations.append(key)
	return spawnLocations

func pick_end_zone() -> Array[Vector2i]:
	var endLocations:Array[Vector2i]
	var sortedKeys:Array[Vector2i] = playfield.keys()
	sortedKeys.sort_custom(sort_vectors_row)
	
	# selects tiles at the start of each row
	var currentRow:int = -50
	for key:Vector2i in sortedKeys:
		if key.y != currentRow:
			currentRow = key.y
			endLocations.append(key)
			playfield[key].change_currentState(1)
	return endLocations

func generate_playgrid(_rows:int = -1, _cols:int = -1) -> Dictionary[Vector2i, GlobalEnums.Occupation]:
	var playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]
	if _rows == -1 or _cols == -1:
		make_default_grid()
	else:
		generate_rect_grid(_rows, _cols)
	for key in playfield:
		playfieldOccupation[key] = GlobalEnums.Occupation.EMPTY
	return playfieldOccupation

func resolve_playfield(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> void:
	for tile:Vector2i in playfield:
		playfield[tile]._on_end_turn(playfieldOccupation)

func make_default_grid() -> void:
	generate_rect_grid(spawnRows, spawnCols)

func generate_rect_grid(numRows:int, numCols:int) -> void:
	playfield.clear()
	for row in range(-floor(numRows/2.0), ceil(numRows/2.0)):
		for col in range(numCols):
			var newTile:TileNode = tileScene.instantiate()
			add_child(newTile)
			playfield[Vector2i(col, row)] = newTile
			newTile.init_tile(Vector2i(col, row))
			newTile.position = Vector2(col*tileSpacing, row*tileSpacing) + position

# helper functions
func sort_vectors_row(a: Vector2i, b: Vector2i) -> bool:
	if a.y == b.y:
		return a.x < b.x
	return a.y < b.y

func sort_vectors_row_reverse(a: Vector2i, b: Vector2i) -> bool:
	if a.y == b.y:
		return a.x > b.x
	return a.y > b.y

func sort_vectors_col(a: Vector2i, b: Vector2i) -> bool:
	if a.x == b.x:
		return a.y < b.y
	return a.x < b.x
