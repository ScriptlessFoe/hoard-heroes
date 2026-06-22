extends RefCounted
class_name Element

var elementName:String = "Element"

var popOnCreation:bool = false
var popOnPop:bool = true
var popOnStay:bool = false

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
