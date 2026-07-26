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
	if source == GlobalEnums.ElementSource.ENEMY:
		var tags:Dictionary[String, Variant] = {
			"value" : 1,
			"element" : "charged",
			"area" : [ 
				Vector2i(1,0), 
				Vector2i(1,1), 
				Vector2i(1,-1), 
				Vector2i(2,0), 
			],
			"delayed" : null
		}
		_element_action_signal(GlobalEnums.Target.AREA, GlobalEnums.Type.ELEMENT, tags)
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop(_arg:Variant = null) -> bool:
	var count:int = _arg
	_element_action_signal(GlobalEnums.Target.ENEMY, GlobalEnums.Type.DAMAGE, {"value": (count)*2})
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay(_arg:Variant = null) -> bool:
	
	return popOnStay
