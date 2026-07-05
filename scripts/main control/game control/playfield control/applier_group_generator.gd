extends Node
class_name ApplierGroupGenerator

@export var applierGroupScene:PackedScene

var spawnApplierGroupSignal:Signal = GlobalSignalBus.spawnApplierGroup

var tileSpacing:int
var tileSize:Vector2:
	get:
		return Vector2(tileSpacing, tileSpacing)
var position
var gridOffset:Vector2

func init_applier_gen(gridSpacing:int, pos:Vector2) -> void:
	tileSpacing = gridSpacing
	position = pos
	gridOffset = pos - pos.snapped(tileSize)
	
	spawnApplierGroupSignal.connect(spawn_applierGroup)
	# spawn_applierGroup(Vector2(1600, 200), {Vector2i(0, 0):"fire", Vector2i(1, 0):"fire", Vector2i(0, 1):"fire"})

func spawn_applierGroup(applierPos:Vector2, area:Array[Vector2i], element:String, multi:int) -> void:
	var newApplierGroup:ApplierGroup = applierGroupScene.instantiate()
	add_child(newApplierGroup)
	newApplierGroup.init_applier_group(tileSpacing, position, applierPos, gridOffset, area, element, multi)
	
	# when summoned from the signal, the group can already be dragging upon spawn
	newApplierGroup.isDragging = true
	
