extends Node2D
class_name EnemyNode

enum MovementActions { # what to do for different kinds of tile occupation
	AVOID,
	STOP
}

@export var spriteTexture:Texture
@export var damageNumberScene:PackedScene

@export var moveSteps:int = 1
@export var movementPattern:Dictionary[Vector2i, MovementActions] = {
	Vector2i(-1, 0) : MovementActions.AVOID,
	Vector2i(-1, 1) : MovementActions.AVOID,
	Vector2i(-1, -1) : MovementActions.STOP
}
@export var isDasher:bool = false
@export var maxHealth:int = 10

@export var audienceOnDeath:int = 3
@export var audienceOnHoard:int = -5

@onready var sprite:Sprite2D = %Sprite2D
@onready var moveIcon:Sprite2D = %MoveIcon
@onready var elementQueue:ElementQueue = %ElementQueue
@onready var healthBar:HealthBar = %HealthBar

var health:int
var stepCount:int
var isInEndZone:bool = false
var slowed:bool = false

var identifer:int
var location:Vector2i

var exitingTree:bool = false

func _ready() -> void:
	elementQueue.elementSignalBubble.connect(_on_action_event)
	elementQueue.source = GlobalEnums.ElementSource.ENEMY
	
	sprite.texture = spriteTexture
	health = maxHealth
	stepCount = moveSteps
	
	healthBar.init_health_bar(maxHealth)
	update_moveIcon()

func init_enemy(id:int, loc:Vector2i) -> void:
	identifer = id
	location = loc

func take_damage(damage:int) -> void:
	health -= damage
	healthBar.update_health_bar(health, maxHealth)
	spawn_damage_number(damage)
	
	if health <= 0 and exitingTree == false:
		GlobalSignalBus.enemyDeathSignal.emit(identifer)
		GlobalSignalBus.changeAudience.emit(audienceOnDeath)
		exitingTree = true

func add_steps(steps:int) -> void:
	if not slowed:
		stepCount += steps
	update_moveIcon()

func perform_step(playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation]) -> void:
	if exitingTree:
		return
	stepCount -= 1
	if stepCount <= 0:
		if isInEndZone and exitingTree == false:
			GlobalSignalBus.enemyReachedHoard.emit(identifer)
			GlobalSignalBus.changeAudience.emit(audienceOnHoard)
			exitingTree = true
		
		for moveVector:Vector2i in movementPattern:
			var action:MovementActions = movementPattern[moveVector]
			if move(moveVector, playfieldOccupation, isDasher):
				stepCount = moveSteps
				slowed = false
				break
			else:
				if action == MovementActions.AVOID:
					continue
				if action == MovementActions.STOP:
					break
	
	update_moveIcon()

func move(moveVector:Vector2i, playfieldOccupation:Dictionary[Vector2i, GlobalEnums.Occupation], isJump = false) -> bool:
	if exitingTree:
		return false
	
	if isJump:
		if not playfieldOccupation.has(location + moveVector):
			return false
		
		var tileOccupation:GlobalEnums.Occupation = playfieldOccupation[location + moveVector]
		if tileOccupation != GlobalEnums.Occupation.EMPTY:
			return false
	else:
		# test x coords up to the target movement, and stop early if obstacle incountered
		var xBetweens:Array
		if moveVector.x > 0:
			xBetweens = range(1, moveVector.x + 1)
		else:
			xBetweens = range(-1, moveVector.x - 1, -1)
		
		var lastValid:Vector2i = Vector2i(0,0)
		for xCoord:int in xBetweens:
			var testLoc:Vector2i = Vector2i(xCoord, moveVector.y)
			if not playfieldOccupation.has(location + testLoc):
				break
			
			var tileOccupation:GlobalEnums.Occupation = playfieldOccupation[location + testLoc]
			if tileOccupation != GlobalEnums.Occupation.EMPTY:
				break
			lastValid = testLoc
		
		if lastValid.length() == 0:
			return false
		
		moveVector = lastValid
	
	playfieldOccupation[location] = GlobalEnums.Occupation.EMPTY 
	playfieldOccupation[location + moveVector] = GlobalEnums.Occupation.ENEMY
	location = location + moveVector
	isInEndZone = false # assume movement places enemy outside of end zone
	return true

func animate_death() -> void:
	var tweenDuration = 0.7
	
	var finalPos:Vector2 = Vector2(global_position.x + (randf_range(100,200)*([-1, 1].pick_random())), 950)
	var finalRot:float = randf_range(-3,3)
	
	var tween:Tween = create_tween().set_parallel(true)
	tween.tween_property(self, "global_position:x", finalPos.x, tweenDuration)\
		.from(global_position.x)\
		.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(self, "global_position:y", finalPos.y, tweenDuration)\
		.from(global_position.y)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_IN)
	tween.tween_property(self, "rotation", finalRot, tweenDuration)\
		.from(rotation)\
		.set_trans(Tween.TRANS_QUAD)\
		.set_ease(Tween.EASE_IN)
	
	await tween.finished
	queue_free()

func update_moveIcon() -> void:
	if stepCount == 1:
		moveIcon.show()
	else:
		moveIcon.hide()
	await get_tree().process_frame

func spawn_damage_number(value:int) -> void:
	var damageNumber:UI_DamageNumber = damageNumberScene.instantiate()
	add_child(damageNumber)
	damageNumber.init_label(value)

# signal
func _on_end_turn() -> void:
	elementQueue._on_end_turn()

func _on_action_event(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	if not target == GlobalEnums.Target.PARENT:
		tags["location"] = location
		GlobalSignalBus.playfieldActionRequest.emit(target, type, tags)
		return
	match type:
		GlobalEnums.Type.DAMAGE:
			if tags.has("value"):
				take_damage(tags["value"])
			else:
				print("missing value tag: ", tags)
		GlobalEnums.Type.MOVE:
			print("got move action: ", tags)
			if tags.has("value") and tags.has("occupation"):
				move(tags["value"], tags["occupation"])
			else:
				print("missing value or occupation tag: ", tags)
		GlobalEnums.Type.SLOW:
			if tags.has("value") and tags.has("frozen"):
				# if frozen, bypass slowed buffer
				if tags["frozen"]:
					slowed = false
					add_steps(tags["value"])
					slowed = true
				else:
					add_steps(tags["value"])
					slowed = true
			else:
				print("missing value or frozen tag: ", tags)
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
