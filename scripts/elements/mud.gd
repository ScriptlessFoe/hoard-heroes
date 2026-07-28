extends Element
class_name Element_Mud

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "mud"
	
	popOnCreation = false
	popOnPop = true
	popOnStay = false

# use _element_action_signal(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) to send action requests

# returns false if stays on stack, return true if pops
func on_creation(_arg:Variant = null) -> bool:
	if source == GlobalEnums.ElementSource.ENEMY:
		var tags:Dictionary[String, Variant] = {
			"value" : 1,
			"element" : "mud",
			"delayed" : null
		}
		_element_action_signal(GlobalEnums.Target.TILE, GlobalEnums.Type.ELEMENT, tags)
	if source == GlobalEnums.ElementSource.TILE:
		var tags:Dictionary[String, Variant] = {
			"value" : 3,
			"frozen" : false
		}
		_element_action_signal(GlobalEnums.Target.ENEMY, GlobalEnums.Type.SLOW, tags)
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop(_arg:Variant = null) -> bool:
	_element_action_signal(GlobalEnums.Target.PARENT, GlobalEnums.Type.DAMAGE, {"value": 2})
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay(_arg:Variant = null) -> bool:
	
	return popOnStay
