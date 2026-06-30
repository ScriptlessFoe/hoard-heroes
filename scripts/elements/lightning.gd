extends Element
class_name Element_Lightning

func _init(src:GlobalEnums.ElementSource) -> void:
	source = src
	
	elementName = "lightning"
	
	popOnCreation = false
	popOnPop = true
	popOnStay = false

# returns false if stays on stack, return true if pops
func on_creation() -> bool:
	
	return popOnCreation

# returns false if stays on stack, return true if pops
func on_pop() -> bool:
	
	return popOnPop

# returns false if stays on stack, return true if pops
func on_stay() -> bool:
	
	return popOnStay
