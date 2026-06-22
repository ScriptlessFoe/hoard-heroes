extends Element
class_name Element_Poison

func _init() -> void:
	elementName = "poison"
	
	popOnCreation = false
	popOnPop = true
	popOnStay = false

# returns false if stays on stack, return true if pops
func on_creation() -> bool:
	
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop() -> bool:
	
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay() -> bool:
	
	return popOnStay
