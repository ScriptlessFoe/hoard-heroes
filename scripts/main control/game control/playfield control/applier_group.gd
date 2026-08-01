extends Node2D
class_name ApplierGroup

@export var borderSpriteScene:PackedScene

@onready var area2d:Area2D = %Area2D

var tileSpacing:int
var tileSize:Vector2:
	get:
		return Vector2(tileSpacing, tileSpacing)
var gridPosition:Vector2
var originalPosition:Vector2
var gridOffset:Vector2

var isDragging = false
var isHoveringGrid = false
var isSnapping = false

var applierArea:Array[Vector2i]
var element:String
var multiplier:int
var overlappingAreasCount:int = 0

var location:GlobalEnums.BalconyLocation
var spellIndex:int
var gridLoc:Vector2i

signal grabbed
signal released

func init_applier_group(tileSpace:int, gridPos:Vector2, orgPos:Vector2, offset:Vector2, area:Array[Vector2i], ele:String, multi:int, loc:GlobalEnums.BalconyLocation, spellInd:int) -> void: # will eventually set up parameters like shape and element type, as a dict?
	tileSpacing = tileSpace
	gridPosition = gridPos
	originalPosition = orgPos
	gridOffset = offset
	applierArea = area
	element = ele
	multiplier = multi
	location = loc
	spellIndex = spellInd
	
	global_position = originalPosition
	setup_border_sprites()

func _process(_delta: float) -> void:
	if not isDragging:
		return
		
	if isHoveringGrid:
		var proposedSnap:Vector2 = (get_global_mouse_position() - gridOffset).snapped(tileSize) + gridOffset
		if is_position_valid(proposedSnap):
			isSnapping = true
			global_position = proposedSnap
			return
	
	isSnapping = false
	global_position = get_global_mouse_position()

# check if the position the group is being moved to will snap to the field
func is_position_valid(test_global_position: Vector2) -> bool:
	var spaceState:PhysicsDirectSpaceState2D = get_world_2d().direct_space_state
	var overlapFound:bool = false
	
	# query each child to see if one will intersect the playfield after the snap
	for child in area2d.get_children():
		if child is CollisionShape2D: 
			var query:PhysicsShapeQueryParameters2D = PhysicsShapeQueryParameters2D.new()
			query.shape = child.shape
			
			# form query 
			var child_global_pos = test_global_position + child.position
			query.transform = Transform2D(0, child_global_pos)
			
			query.collision_mask = area2d.collision_mask 
			query.collide_with_areas = true
			query.collide_with_bodies = false
			
			var results = spaceState.intersect_shape(query)
			
			if not results.is_empty():
				overlapFound = true
				break
				
	return overlapFound

func setup_border_sprites():
	for loc:Vector2i in applierArea:
		var newBorder:BorderSprite = borderSpriteScene.instantiate()
		area2d.add_child(newBorder)
		newBorder.init_border_sprite(element)
		newBorder.position = Vector2(loc.x*tileSpacing, loc.y*tileSpacing)

func release_applier() -> void:
	isDragging = false
	released.emit()
	if not isSnapping:
		GlobalSignalBus.placedApplierGroup.emit([false, location, spellIndex])
		queue_free()
		return
	
	# dropped onto the grid
	var relativePos:Vector2 = global_position - gridPosition
	gridLoc = Vector2i(round(relativePos.x/tileSpacing), round(relativePos.y/tileSpacing))

func send_action_request() -> void:
	var tags:Dictionary[String, Variant] = {"location":gridLoc, "area":applierArea, "value":multiplier, "element":element}
	# currently only accounts for appliers consisting entirely of a single element
	GlobalSignalBus.playfieldActionRequest.emit(GlobalEnums.Target.AREA, GlobalEnums.Type.ELEMENT, tags)
	GlobalSignalBus.placedApplierGroup.emit([true, location, spellIndex])
	
	queue_free()

func _on_end_turn() -> void:
	send_action_request()

# basic dragging
func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			get_viewport().set_input_as_handled()
			if isDragging == false:
				grabbed.emit()
			isDragging = true
		else:
			release_applier()

# extra check to prevent not dragging
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if not event.pressed:
			release_applier()

func _on_area_2d_area_entered(_area: Area2D) -> void:
	isHoveringGrid = true
	overlappingAreasCount += 1

func _on_area_2d_area_exited(_area: Area2D) -> void:
	overlappingAreasCount -= 1
	if overlappingAreasCount == 0:
		isHoveringGrid = false
