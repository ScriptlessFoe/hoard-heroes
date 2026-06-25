extends RefCounted
class_name Element

var elementActionType:ElementActionType = ElementActionType.new()
var elementName:String = "Element"

var popOnCreation:bool = false
var popOnPop:bool = true
var popOnStay:bool = false

signal elementSignal

# returns false if stays on stack, return true if pops
func on_creation() -> bool:
	print("on_creation: Element created")
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop() -> bool:
	print("on_pop: Element popped")
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay() -> bool:
	print("on_stay: Element staying")
	return popOnStay

# send signal to parent
func _element_action_signal(target:ElementActionType.Target, type:ElementActionType.Type, tags:Dictionary):
	elementSignal.emit(target, type, tags)
