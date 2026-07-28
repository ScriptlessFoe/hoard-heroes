extends Node2D
class_name TileNode

@export var currentState:int = 0
@export var tileTextures:Array[Texture] = []
var maxStates:int:
	get: return tileTextures.size()

enum Effect {
	NONE,
	LAVA,
	MUD,
	ICE
}

@export var currentEffect:Effect = Effect.NONE
@export var effectTextures:Array[Texture] = []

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

func update_tile_effect() -> void:
	if elementQueue.elementQueue.size() == 0:
		currentEffect = Effect.NONE
	else:
		for element:Element in elementQueue.elementQueue:
			match element.elementName:
				"lava":
					currentEffect = Effect.LAVA
					break
				"mud":
					currentEffect = Effect.MUD
					break
				"ice":
					currentEffect = Effect.ICE
					break
				"fire":
					if currentEffect != Effect.LAVA:
						currentEffect = Effect.NONE
						break
				"earth":
					if currentEffect != Effect.LAVA and currentEffect != Effect.MUD:
						currentEffect = Effect.NONE
						break
				"water":
					if currentEffect != Effect.MUD and currentEffect != Effect.ICE:
						currentEffect = Effect.NONE
						break
				"cold":
					if currentEffect != Effect.ICE:
						currentEffect = Effect.NONE
						break
				_:
					currentEffect = Effect.NONE
					break
	
	effectSprite.texture = effectTextures[currentEffect]

func trigger_tile_effect(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> void:
	var tags:Dictionary[String, Variant]
	match currentEffect:
		Effect.LAVA:
			tags = {
					"location" : location,
					"value" : 2
				}
			GlobalSignalBus.playfieldActionRequest.emit(GlobalEnums.Target.ENEMY, GlobalEnums.Type.DAMAGE, tags)
			tags = {
					"location" : location,
					"value" : 1,
					"element" : "fire"
				}
			GlobalSignalBus.playfieldActionRequest.emit(GlobalEnums.Target.ENEMY, GlobalEnums.Type.ELEMENT, tags)
		Effect.MUD:
			tags = {
					"location" : location,
					"value" : 2,
					"frozen" : false
				}
			GlobalSignalBus.playfieldActionRequest.emit(GlobalEnums.Target.ENEMY, GlobalEnums.Type.SLOW, tags)
		Effect.ICE:
			if playfieldOccupation[location] == GlobalEnums.Occupation.ENEMY:
				tags = {
					"location" : location,
					"value" : 1,
					"frozen" : true
				}
				GlobalSignalBus.playfieldActionRequest.emit(GlobalEnums.Target.ENEMY, GlobalEnums.Type.SLOW, tags)
			else:
				playfieldOccupation[location] = GlobalEnums.Occupation.OBJECT
	
	if currentEffect != Effect.ICE and playfieldOccupation[location] == GlobalEnums.Occupation.OBJECT:
		playfieldOccupation[location] = GlobalEnums.Occupation.EMPTY

# enemies resolve first, so trigger tile effects before updating queue and tile effect
func _on_end_turn(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> void:
	update_tile_effect()
	trigger_tile_effect(playfieldOccupation)
	elementQueue._on_end_turn()
	update_tile_effect()

func _on_action_event(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	if not target == GlobalEnums.Target.PARENT:
		tags["location"] = location
		GlobalSignalBus.playfieldActionRequest.emit(target, type, tags)
		return
	match type:
		GlobalEnums.Type.ELEMENT:
			if tags.has("value") and tags.has("element"):
				for _i in range(tags["value"]):
					elementQueue.push_element(tags["element"])
				update_tile_effect()
			else:
				print("missing value or type tag: ", tags)

#func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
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
