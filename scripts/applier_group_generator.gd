extends Node
class_name ApplierGroupGenerator

@export var applierGroupScene:PackedScene

var tileSpacing:int
var tileSize:Vector2:
	get:
		return Vector2(tileSpacing, tileSpacing)
var gridOffset:Vector2

func init_applier_gen(gridSpacing:int, pos:Vector2) -> void:
	tileSpacing = gridSpacing
	gridOffset = pos - pos.snapped(tileSize)
	
	spawn_applierGroup(Vector2(1600, 200), {Vector2i(0, 0):"fire", Vector2i(1, 0):"fire", Vector2i(0, 1):"fire"})

func spawn_applierGroup(pos:Vector2, apps:Dictionary[Vector2i, String]) -> void:
	var newApplierGroup:ApplierGroup = applierGroupScene.instantiate()
	add_child(newApplierGroup)
	newApplierGroup.init_applier_group(tileSpacing, pos, gridOffset, apps)
	
