extends Node2D
class_name EnemyNode

enum MovementActions { # what to do for different kinds of tile occupation
	MOVE,
	AVOID,
	STOP
}

@export var moveSteps:int = 2
@export var movementPattern:Dictionary[Vector2i, Dictionary] = {
	Vector2i(0, 1) : {
		GlobalEnums.Occupation.EMPTY : MovementActions.MOVE,
		GlobalEnums.Occupation.HAZARD : MovementActions.MOVE,
		GlobalEnums.Occupation.ENEMY : MovementActions.AVOID,
		GlobalEnums.Occupation.OBJECT : MovementActions.STOP,
	},
	Vector2i(1, 1) : {
		GlobalEnums.Occupation.EMPTY : MovementActions.MOVE,
		GlobalEnums.Occupation.HAZARD : MovementActions.MOVE,
		GlobalEnums.Occupation.ENEMY : MovementActions.AVOID,
		GlobalEnums.Occupation.OBJECT : MovementActions.STOP,
	},
	Vector2i(-1, 1) : {
		GlobalEnums.Occupation.EMPTY : MovementActions.MOVE,
		GlobalEnums.Occupation.HAZARD : MovementActions.MOVE,
		GlobalEnums.Occupation.ENEMY : MovementActions.AVOID,
		GlobalEnums.Occupation.OBJECT : MovementActions.STOP,
	}
}
@export var maxHealth:int = 100

@onready var sprite = %Sprite2D
@onready var elementQueue:ElementQueue = %ElementQueue
@onready var healthBar:HealthBar = %HealthBar

var health:int
var stepCount:int

var identifer:int
var location:Vector2i

func _ready() -> void:
	elementQueue.elementSignalBubble.connect(_on_action_event)
	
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
		queue_free()

func perform_step(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> Dictionary[Vector2i, GlobalEnums.Occupation]:
	stepCount -= 1
	if stepCount <= 0:
		var result = move(playfieldOccupation)
		if typeof(result) == TYPE_DICTIONARY:
			playfieldOccupation = result
			stepCount = moveSteps
	
	return playfieldOccupation

func move(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> Variant: # consider changing this to return a valid movement vector instead
	for moveVector:Vector2i in movementPattern:
		if not playfieldOccupation.has(location + moveVector):
			continue
		
		var tileOccupation:GlobalEnums.Occupation = playfieldOccupation[location + moveVector]
		var action = movementPattern[moveVector][tileOccupation]
		
		if action == MovementActions.MOVE:
			playfieldOccupation[location] = GlobalEnums.Occupation.EMPTY # danger - may set a hazard tile's occupation to empty
			playfieldOccupation[location + moveVector] = GlobalEnums.Occupation.ENEMY
			location = location + moveVector
			return playfieldOccupation
		if action == MovementActions.AVOID:
			continue
		if action == MovementActions.STOP:
			return false
		
	return false

func _on_end_turn(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> Dictionary[Vector2i, GlobalEnums.Occupation]:
	elementQueue._on_end_turn()
	playfieldOccupation = perform_step(playfieldOccupation)
	return playfieldOccupation

func _on_action_event(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary) -> void:
	if not target == GlobalEnums.Target.PARENT:
		GlobalSignalBus.globalElementActionRequest.emit(target, type, tags)
		return

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var newElement:Element = Element_Fire.new()
			elementQueue.push_element(newElement)
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			var newElement:Element = Element_Water.new()
			elementQueue.push_element(newElement)
		if event.button_index == MOUSE_BUTTON_MIDDLE and event.pressed:
			elementQueue.pop_element()

func _on_area_2d_mouse_entered() -> void:
	elementQueue.displayFull = true

func _on_area_2d_mouse_exited() -> void:
	elementQueue.displayFull = false
