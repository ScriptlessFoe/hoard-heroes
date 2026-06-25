extends Node
class_name GridGenerator

@export var maxGridEdgeSize:int = 10
@export var spawnRows:int = 5
@export var spawnCols:int = 7
@export var tileScene:PackedScene

var tileSpacing:int
var position:Vector2

func init_grid_gen(gridSpacing:int, pos:Vector2) -> void:
	tileSpacing = gridSpacing
	position = pos

func make_default_grid() -> Dictionary[Vector2i, TileNode]:
	return generate_rect_grid(spawnRows, spawnCols)

func generate_rect_grid(numRows:int, numCols:int) -> Dictionary[Vector2i, TileNode]:
	var grid:Dictionary[Vector2i, TileNode] = {}
	for row in range(numRows):
		for col in range(numCols):
			var newTile:TileNode = tileScene.instantiate()
			add_child(newTile)
			grid[Vector2i(row, col)] = newTile
			newTile.position = Vector2(row*tileSpacing, col*tileSpacing) + position
	return grid
