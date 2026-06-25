extends Node2D
class_name EnemyNode

@export var moveSteps:int = 1
@export var maxHealth:int = 100

@onready var sprite = %Sprite2D
@onready var elementQueue:ElementQueue = %ElementQueue
@onready var healthBar:HealthBar = %HealthBar

var health:int
var stepCount:int
var location:Vector2i

func _ready() -> void:
	elementQueue.elementSignalBubble.connect(_on_element_action_event)
	
	health = maxHealth
	stepCount = moveSteps
	
	healthBar.init_health_bar(maxHealth)

func init_enemy(loc:Vector2i) -> void:
	location = loc

func take_damage(damage:int) -> void:
	health -= damage
	healthBar.update_health_bar(health, maxHealth)
	
	if health <= 0:
		queue_free()

func perform_step() -> void:
	stepCount -= 1
	if stepCount <= 0:
		move()
		stepCount = moveSteps

func move() -> void:
	pass

func _on_end_turn():
	elementQueue._on_end_turn()
	perform_step()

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

func _on_area_2d_mouse_entered() -> void:
	elementQueue.displayFull = true

func _on_area_2d_mouse_exited() -> void:
	elementQueue.displayFull = false
