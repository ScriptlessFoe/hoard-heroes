extends Resource
class_name String2Element

var stringDict:Dictionary[String, GDScript] = {
	# null element
	"null" : Element,
	
	# base elements
	"air" : Element_Air,
	"cold" : Element_Cold,
	"earth" : Element_Earth,
	"fire" : Element_Fire,
	"lightning" : Element_Lightning,
	"water" : Element_Water,
	
	# level 1 reactions
	"bite" : Element_Bite,
	"bolt" : Element_Bolt,
	"charged" : Element_Charged,
	"gust" : Element_Gust,
	"ice" : Element_Ice,
	"lava" : Element_Lava,
	"magnet" : Element_Magnet,
	"mud" : Element_Mud,
	"poison" : Element_Poison,
	"steam" : Element_Steam,
	
}

## returns GDScript if valid, null if invalid
func string_to_element(string:String) -> Variant:
	if stringDict.has(string):
		return stringDict[string]
	print("ele_string_dict: element name not found")
	return null
