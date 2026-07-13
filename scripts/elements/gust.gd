extends Element
class_name Element_Gust

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "gust"
	
	popOnCreation = true
	popOnPop = true
	popOnStay = false

# use _element_action_signal(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) to send action requests

# returns false if stays on stack, return true if pops
func on_creation(_arg:Variant = null) -> bool:
	var spreadElement:String = _arg
	var tags:Dictionary[String, Variant] = {
		"value" : 1,
		"element" : spreadElement,
		"area" : [
			Vector2i(0,0), 
			Vector2i(0,1), 
			Vector2i(0,-1), 
			Vector2i(-1,0), 
			Vector2i(1,0), 
			Vector2i(1,1), 
			Vector2i(1,-1), 
			Vector2i(-1,1), 
			Vector2i(-1,-1)
		]
	}
	_element_action_signal(GlobalEnums.Target.AREA, GlobalEnums.Type.ELEMENT, tags)
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop(_arg:Variant = null) -> bool:
	
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay(_arg:Variant = null) -> bool:
	
	return popOnStay
