extends Marker2D
class_name GridGenerator

@export var maxGridEdgeSize:int = 10
@export var spawnRows:int = 5
@export var spawnCols:int = 7
@export var tileSpacing = 120
@export var tileScene:PackedScene

var button:Button
var grid:Dictionary = {}

func make_default_grid() -> void:
	generate_rect_grid(spawnRows, spawnCols)

func generate_rect_grid(numRows:int, numCols:int) -> void:
	for row in range(numRows):
		for col in range(numCols):
			var new_tile:TileNode = tileScene.instantiate()
			add_child(new_tile)
			grid[Vector2i(row, col)] = new_tile
			new_tile.position = Vector2(row*tileSpacing, col*tileSpacing)
			new_tile.link_button_signal(button)

func set_button(b:Button) -> void:
	button = b
