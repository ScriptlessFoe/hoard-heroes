extends Node2D
class_name ElementQueue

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

signal elementSignalBubble
signal elementQueueChanged

func push_element(elementString:String) -> void:
	var v = elementString2Element.string_to_element(elementString)
	if v is not GDScript:
		return
	var value:GDScript = v
	var element:Element = value.new(source)
	
	var popNow:bool = element.on_creation()
	if not popNow:
		elementQueue.push_back(element)
		element.elementSignal.connect(_element_action_signal_bubbler)
	update_visual_list()

func pop_element(_index:int = 0, _triggerEffect = true) -> void:
	if queueSize == 0 or _index >= queueSize:
		return
	var element:Element = elementQueue[_index]
	if _triggerEffect:
		var popNow:bool = element.on_pop()
		if popNow:
			elementQueue.pop_at(_index)
	else: 
		elementQueue.pop_at(_index)
	update_visual_list()

# checks for reactions AND actives on_stay effects - may want to separate these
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
			i += 1
	update_visual_list()

# compares elements of current and next index for reaction
# return true on successful reaction, return false on no reaction
func check_reaction(i:int) -> bool:
	if (i + 1) >= queueSize:
		return false
	var reaction:String = elementReactionTable.getReaction(elementQueue[i].elementName, elementQueue[i+1].elementName)
	if reaction == "":
		return false
	
	pop_element(i+1, false)
	pop_element(i, false)
	push_element(reaction)
	return true

func update_visual_list():
	elementSpriteGen._on_element_queue_changed(elementQueue, displayFull)
	elementQueueChanged.emit(elementQueue, displayFull)

func _on_end_turn():
	iterate_stack()
	pop_element()

func _element_action_signal_bubbler(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) -> void:
	elementSignalBubble.emit(target, type, tags)
