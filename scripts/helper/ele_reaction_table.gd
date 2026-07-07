extends Resource
class_name ReactionTable

@export var reactionDict:Dictionary = {
	"air" : {
		"cold" : "gust",
		"earth" : "gust",
		"fire" : "gust",
		"lightning" : "bolt",
		"water" : "gust"
	},
	
	"cold" : {
		"earth" : "poison",
		"fire" : "bite",
		"lightning" : "magnet",
		"water" : "ice"
	},
	
	"earth" : {
		"fire" : "lava",
		"lightning" : "charged",
		"water" : "mud"
	},
	
	"fire" : {
		"lightning" : "charged",
		"water" : "steam"
	},
	
	"lightning" : {
		"water" : "charged"
	}
}

func getReaction(elementOne:String, elementTwo:String) -> String:
	if (elementOne > elementTwo) :
		var temp:String = elementOne
		elementOne = elementTwo
		elementTwo = temp
	if reactionDict.has(elementOne) and reactionDict[elementOne].has(elementTwo):
		return reactionDict[elementOne][elementTwo]
	return ""
