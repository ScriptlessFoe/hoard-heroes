extends Element
class_name Element_Lava

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "lava"
	
	popOnCreation = false
	popOnPop = true
	popOnStay = false

# use _element_action_signal(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant]) to send action requests

# returns false if stays on stack, return true if pops
func on_creation(_arg:Variant = null) -> bool:
	if source == GlobalEnums.ElementSource.ENEMY:
		var tags:Dictionary[String, Variant] = {
			"value" : 1,
			"element" : "lava",
			"delayed" : null
		}
		_element_action_signal(GlobalEnums.Target.TILE, GlobalEnums.Type.ELEMENT, tags)
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop(_arg:Variant = null) -> bool:
	var tags:Dictionary[String, Variant]
	if source == GlobalEnums.ElementSource.ENEMY:
		tags = {
			"value" : 2
		}
		_element_action_signal(GlobalEnums.Target.ENEMY, GlobalEnums.Type.DAMAGE, tags)
		tags = {
			"value" : 1,
			"element" : "fire"
		}
		_element_action_signal(GlobalEnums.Target.ENEMY, GlobalEnums.Type.ELEMENT, tags)
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay(_arg:Variant = null) -> bool:
	
	return popOnStay
