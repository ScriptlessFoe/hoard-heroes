extends Node2D
class_name TileNode

@export var currentState:int = 0
@export var maxStates:int = 10
@export var tileTextures:Array[Texture] = []

@onready var sprite = %Sprite2D
@onready var elementQueue:ElementQueue = %ElementQueue

func update_sprite() -> void:
	sprite.texture = tileTextures[currentState]

func change_currentState(state: int) -> void:
	currentState = state
	
	if currentState < 0:
		currentState = 0
	if currentState >= maxStates:
		currentState = maxStates-1
	
	update_sprite()

func _ready() -> void:
	elementQueue.elementSignalBubble.connect(_on_element_action_event)
	if maxStates != tileTextures.size():
		push_warning("tile: max number of states does not match number of textures")
	update_sprite()

func _on_end_turn() -> void:
	elementQueue._on_end_turn()

func _on_element_action_event(target:ElementActionType.Target, type:ElementActionType.Type, tags:Dictionary) -> void:
	if not target == ElementActionType.Target.PARENT:
		GlobalSignalBus.elementActionSignalGlobal.emit(target, type, tags)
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
		change_currentState(elementQueue.queueSize)

func _on_element_queue_changed(_elementQueue:Array[Element], _displayFull:bool) -> void:
	change_currentState(elementQueue.queueSize)
	update_sprite()

func _on_area_2d_mouse_entered() -> void:
	elementQueue.displayFull = true

func _on_area_2d_mouse_exited() -> void:
	elementQueue.displayFull = false
