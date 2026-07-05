extends Node2D
class_name EnemyNode

enum MovementActions { # what to do for different kinds of tile occupation
	AVOID,
	STOP
}

@export var moveSteps:int = 2
@export var movementPattern:Dictionary[Vector2i, MovementActions] = {
	Vector2i(-1, 0) : MovementActions.AVOID,
	Vector2i(-1, 1) : MovementActions.AVOID,
	Vector2i(-1, -1) : MovementActions.STOP
}
@export var maxHealth:int = 10

@onready var sprite = %Sprite2D
@onready var elementQueue:ElementQueue = %ElementQueue
@onready var healthBar:HealthBar = %HealthBar

var health:int
var stepCount:int
var isInEndZone:bool = false

var identifer:int
var location:Vector2i

func _ready() -> void:
	elementQueue.elementSignalBubble.connect(_on_action_event)
	elementQueue.source = GlobalEnums.ElementSource.ENEMY
	
	health = maxHealth
	stepCount = moveSteps
	
	healthBar.init_health_bar(maxHealth)

func init_enemy(id:int, loc:Vector2i) -> void:
	identifer = id
	location = loc

func take_damage(damage:int) -> void:
	health -= damage
	healthBar.update_health_bar(health, maxHealth)
	
	if health <= 0:
		GlobalSignalBus.enemyDeathSignal.emit(identifer)
		queue_free() 

func add_steps(steps:int) -> void:
	stepCount += steps

func perform_step(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> void:
	stepCount -= 1
	if stepCount <= 0:
		if isInEndZone:
			GlobalSignalBus.enemyReachedHoard.emit(identifer)
			queue_free()
		
		for moveVector:Vector2i in movementPattern:
			var action:MovementActions = movementPattern[moveVector]
			if move(moveVector, playfieldOccupation):
				stepCount = moveSteps
				break
			else:
				if action == MovementActions.AVOID:
					continue
				if action == MovementActions.STOP:
					break

func move(moveVector:Vector2i, playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> bool:
	if is_queued_for_deletion():
		return false
	
	if not playfieldOccupation.has(location + moveVector):
		return false
	
	var tileOccupation:GlobalEnums.Occupation = playfieldOccupation[location + moveVector]
	if tileOccupation != GlobalEnums.Occupation.EMPTY:
		return false
	
	playfieldOccupation[location] = GlobalEnums.Occupation.EMPTY 
	playfieldOccupation[location + moveVector] = GlobalEnums.Occupation.ENEMY
	location = location + moveVector
	isInEndZone = false # assume movement places enemy outside of end zone
	return true

func _on_end_turn(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> void:
	elementQueue._on_end_turn()
	if not is_queued_for_deletion(): # prevent stepping after dying
		perform_step(playfieldOccupation)

func _on_action_event(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	if not target == GlobalEnums.Target.PARENT:
		tags.merge({"location" : location})
		GlobalSignalBus.playfieldActionRequest.emit(target, type, tags)
		return
	match type:
		GlobalEnums.Type.DAMAGE:
			if tags.has("value"):
				take_damage(tags["value"])
			else:
				print("missing value tag: ", tags)
		GlobalEnums.Type.MOVE:
			if tags.has("value") and tags.has("occupation"):
				move(tags["value"], tags["occupation"])
			else:
				print("missing value or occupation tag: ", tags)
		GlobalEnums.Type.SLOW:
			if tags.has("value"):
				add_steps(tags["value"])
			else:
				print("missing value tag: ", tags)
		GlobalEnums.Type.ELEMENT:
			if tags.has("value") and tags.has("element"):
				for _i in range(tags["value"]):
					elementQueue.push_element(tags["element"])
			else:
				print("missing value or type tag: ", tags)

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	pass
	#if event is InputEventMouseButton:
		#if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			#elementQueue.push_element("fire")
		#if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			#elementQueue.push_element("water")
		#if event.button_index == MOUSE_BUTTON_MIDDLE and event.pressed:
			#elementQueue.pop_element()

func _on_area_2d_mouse_entered() -> void:
	elementQueue.displayFull = true

func _on_area_2d_mouse_exited() -> void:
	elementQueue.displayFull = false
