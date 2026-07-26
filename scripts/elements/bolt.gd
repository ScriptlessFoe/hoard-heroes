extends Element
class_name Element_Bolt

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "bolt"
	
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
		"value" : 2, 
		"area" : [
			Vector2i(0,0), 
			Vector2i(0,1), 
			Vector2i(0,-1), 
			Vector2i(-1,0), 
			Vector2i(1,0), 
			Vector2i(0,2), 
			Vector2i(0,-2), 
			Vector2i(-2,0), 
			Vector2i(2,0)
		]
	}
	_element_action_signal(GlobalEnums.Target.AREA, GlobalEnums.Type.DAMAGE, tags)
	tags = {
		"value" : 1,
		"element" : "lightning",
		"area" : [
			Vector2i(0,0), 
			Vector2i(0,1), 
			Vector2i(0,-1), 
			Vector2i(-1,0), 
			Vector2i(1,0), 
			Vector2i(0,2), 
			Vector2i(0,-2), 
			Vector2i(-2,0), 
			Vector2i(2,0)
		]
	}
	_element_action_signal(GlobalEnums.Target.AREA, GlobalEnums.Type.ELEMENT, tags)
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay(_arg:Variant = null) -> bool:
	
	return popOnStay
