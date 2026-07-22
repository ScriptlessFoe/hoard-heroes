extends Node2D
class_name ElementQueue

@export var elementPopAnimScene:PackedScene
@export var reactionsPerAudience:int = 1

@onready var elementSpriteGen:ElementSpriteGen = %Marker2D

var elementReactionTable:ReactionTable = ReactionTable.new()
var elementString2Element:String2Element = String2Element.new()
var elementQueue:Array[Element] = []
var queueSize:int:
	get: 
		return elementQueue.size()
var displayFull:bool = false:
	set(value):
		displayFull = value
		update_visual_list()
var source:GlobalEnums.ElementSource

var reactionCounter:int = 0
var popAnimationQueue:Array[String] = []

signal elementSignalBubble
signal elementQueueChanged

func push_element(elementString:String, _gustElement:String = "null") -> void:
	var v = elementString2Element.string_to_element(elementString)
	if v is not GDScript:
		return
	var value:GDScript = v
	var element:Element = value.new(source)
	
	element.elementSignal.connect(_element_action_signal_bubbler)
	
	var popNow:bool
	if element is Element_Gust:
		popNow = element.on_creation(_gustElement)
	else:
		popNow = element.on_creation()
	
	if not popNow:
		elementQueue.push_back(element)
	else:
		add_pop_anim(elementString)
	update_visual_list()

func pop_element(_index:int = 0, _triggerEffect = true) -> void:
	if queueSize == 0 or _index >= queueSize:
		return
	var element:Element = elementQueue[_index]
	if _triggerEffect:
		var popNow:bool
		if element is Element_Charged:
			var count:int = elementQueue.reduce(func(accum, ele:Element): if ele is Element_Lightning: return accum+1 else: return accum, 0)
			popNow = element.on_pop(count)
		else:
			popNow = element.on_pop()
		
		if popNow:
			elementQueue.pop_at(_index)
			add_pop_anim(element.elementName)
	else: 
		elementQueue.pop_at(_index)
		add_pop_anim(element.elementName)
	update_visual_list()

# checks for reactions AND actives on_stay effects - may want to separate these
# returns bool for if a reaction was created in the front
func iterate_stack() -> void:
	var size = queueSize
	var i = 0
	while i < size:
		var reactionOccured = check_reaction(i)
		if reactionOccured:
			size = queueSize
		else:
			var element:Element = elementQueue[i]
			var popNow:bool = element.on_stay()
			if popNow:
				elementQueue.pop_at(i)
				size = queueSize
				add_pop_anim(element.elementName)
			i += 1
	update_visual_list()

# compares elements of current and next index for reaction
# return true on successful reaction, return false on no reaction
func check_reaction(i:int) -> bool:
	if (i + 1) >= queueSize:
		return false
	
	var element1:String = elementQueue[i].elementName
	var element2:String = elementQueue[i+1].elementName
	var reaction:String = elementReactionTable.getReaction(element1, element2)
	if reaction == "":
		return false
	
	pop_element(i+1)
	pop_element(i)
	if reaction == "gust":
		if element1 == "air":
			push_element(reaction, element2)
		else:
			push_element(reaction, element1)
	else:
		push_element(reaction)
	
	reactionCounter += 1
	if reactionCounter % reactionsPerAudience == 0:
		GlobalSignalBus.changeAudience.emit(1)
	return true

func update_visual_list() -> void:
	elementSpriteGen._on_element_queue_changed(elementQueue, displayFull)
	elementQueueChanged.emit(elementQueue, displayFull)

func add_pop_anim(elementName:String) -> void:
	popAnimationQueue.append(elementName)

func play_pop_anim_queue() -> void:
	for elementName:String in popAnimationQueue:
		var newPopAnim:Anim_ElementPopAnim = elementPopAnimScene.instantiate()
		add_child(newPopAnim)
		await newPopAnim.init_anim(elementName)
	popAnimationQueue.clear()

func _on_end_turn():
	iterate_stack()
	pop_element()
	play_pop_anim_queue()

func _element_action_signal_bubbler(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	elementSignalBubble.emit(target, type, tags)
