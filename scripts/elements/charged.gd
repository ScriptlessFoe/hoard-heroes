extends Element
class_name Element_Charged

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "charged"
	
	popOnCreation = false
	popOnPop = true
	popOnStay = false

# use _element_action_signal(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) to send action requests

# returns false if stays on stack, return true if pops
func on_creation(_arg:Variant = null) -> bool:
	
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop(_arg:Variant = null) -> bool:
	var count:int = _arg
	_element_action_signal(GlobalEnums.Target.PARENT, GlobalEnums.Type.DAMAGE, {"value": (count+1)*2})
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay(_arg:Variant = null) -> bool:
	
	return popOnStay
