extends Element
class_name Element_Steam

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "steam"
	
	popOnCreation = false
	popOnPop = true
	popOnStay = true

# use _element_action_signal(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) to send action requests

# returns false if stays on stack, return true if pops
func on_creation(_arg:Variant = null) -> bool:
	
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop(_arg:Variant = null) -> bool:
	
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay(_arg:Variant = null) -> bool:
	_element_action_signal(GlobalEnums.Target.ENEMY, GlobalEnums.Type.MOVE, {"value": Vector2i(1,0)})
	_element_action_signal(GlobalEnums.Target.ENEMY, GlobalEnums.Type.MOVE, {"value": Vector2i(1,0)})
	_element_action_signal(GlobalEnums.Target.ENEMY, GlobalEnums.Type.MOVE, {"value": Vector2i(1,0)})
	return popOnStay
