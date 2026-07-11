extends Node2D
class_name TileNode

@export var currentState:int = 0
@export var tileTextures:Array[Texture] = []
var maxStates:int:
	get: return tileTextures.size()

@onready var tileSprite:Sprite2D = %"Tile Sprite"
@onready var effectSprite:Sprite2D = %"Effect Sprite"
@onready var elementQueue:ElementQueue = %ElementQueue

var location:Vector2i
var spriteOpacity:float = 0.5

func _ready() -> void:
	elementQueue.elementSignalBubble.connect(_on_action_event)
	elementQueue.source = GlobalEnums.ElementSource.TILE
	if maxStates != tileTextures.size():
		push_warning("tile: max number of states does not match number of textures")
	update_sprite()

func init_tile(loc:Vector2i):
	location = loc

func update_sprite() -> void:
	tileSprite.texture = tileTextures[currentState]
	tileSprite.self_modulate.a = spriteOpacity

func change_currentState(state: int) -> void:
	currentState = state
	
	clamp(currentState, 0, maxStates)
	
	update_sprite()

func _on_end_turn() -> void:
	elementQueue._on_end_turn()

func _on_action_event(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	if not target == GlobalEnums.Target.PARENT:
		tags.merge({"location" : location})
		GlobalSignalBus.playfieldActionRequest.emit(target, type, tags)
		return
	match type:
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
		#change_currentState(elementQueue.queueSize)

func _on_element_queue_changed(_elementQueue:Array[Element], _displayFull:bool) -> void:
	# change_currentState(elementQueue.queueSize)
	update_sprite()

func _on_area_2d_mouse_entered() -> void:
	elementQueue.displayFull = true
	spriteOpacity = 1
	update_sprite()

func _on_area_2d_mouse_exited() -> void:
	elementQueue.displayFull = false
	spriteOpacity = 0.5
	update_sprite()
