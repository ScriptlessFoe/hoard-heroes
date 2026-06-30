extends Element
class_name Element_Water

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "water"
	
	popOnCreation = false
	popOnPop = true
	popOnStay = false

# returns false if stays on stack, return true if pops
func on_creation() -> bool:
	
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop() -> bool:
	_element_action_signal(GlobalEnums.Target.PARENT, GlobalEnums.Type.DAMAGE, {"value": 25})
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay() -> bool:
	
	return popOnStay
