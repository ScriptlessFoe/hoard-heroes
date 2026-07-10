extends Element
class_name Element_Steam

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "steam"
	
	popOnCreation = false
	popOnPop = true
	popOnStay = true

# returns false if stays on stack, return true if pops
func on_creation() -> bool:
	
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop() -> bool:
	
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay() -> bool:
	_element_action_signal(GlobalEnums.Target.ENEMY, GlobalEnums.Type.MOVE, {"value": Vector2i(1,0)})
	_element_action_signal(GlobalEnums.Target.ENEMY, GlobalEnums.Type.MOVE, {"value": Vector2i(1,0)})
	return popOnStay
