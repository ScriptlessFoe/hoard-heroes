extends RefCounted
class_name Element

var elementName:String = "Element"

var popOnCreation:bool = false
var popOnPop:bool = true
var popOnStay:bool = false

var source:GlobalEnums.ElementSource

signal elementSignal

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src

# returns false if stays on stack, return true if pops
func on_creation() -> bool:
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop() -> bool:
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay() -> bool:
	return popOnStay

# send signal to parent
func _element_action_signal(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]):
	elementSignal.emit(target, type, tags)
