extends Element
class_name Element_Magnet

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "magnet"
	
	popOnCreation = false
	popOnPop = true
	popOnStay = false

# use _element_action_signal(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) to send action requests

# returns false if stays on stack, return true if pops
func on_creation(_arg:Variant = null) -> bool:
	
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop(_arg:Variant = null) -> bool:
	var tags:Dictionary[String, Variant] = {
		"value" : Vector2i(1,0), 
		"area" : [
			Vector2i(0,0), 
			Vector2i(0,1), 
			Vector2i(0,-1), 
			Vector2i(-1,0), 
			Vector2i(-1,1), 
			Vector2i(-1,-1),
			Vector2i(-2,0), 
			Vector2i(-2,1), 
			Vector2i(-2,-1)
		]
	}
	_element_action_signal(GlobalEnums.Target.AREA, GlobalEnums.Type.MOVE, tags)
	_element_action_signal(GlobalEnums.Target.AREA, GlobalEnums.Type.MOVE, tags)
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay(_arg:Variant = null) -> bool:
	
	return popOnStay
