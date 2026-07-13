extends Resource
class_name ElementSpriteLoader

var elementSpritesDict:Dictionary = {
	# null element
	"null" : preload("res://textures/elements/null.png"),
	
	# base elements
	"air" : preload("res://textures/elements/air.png"),
	"cold" : preload("res://textures/elements/cold.png"),
	"earth" : preload("res://textures/elements/earth.png"),
	"fire" : preload("res://textures/elements/fire.png"),
	"lightning" : preload("res://textures/elements/lightning.png"),
	"water" : preload("res://textures/elements/water.png"),
	
	# level 1 reactions
	"bite" : preload("res://textures/elements/bite.png"),
	"bolt" : preload("res://textures/elements/bolt.png"),
	"charged" : preload("res://textures/elements/charged.png"),
	"gust" : preload("res://textures/elements/gust.png"),
	"ice" : preload("res://textures/elements/ice.png"),
	"lava" : preload("res://textures/elements/lava.png"),
	"magnet" : preload("res://textures/elements/magnet.png"),
	"mud" : preload("res://textures/elements/mud.png"),
	"poison" : preload("res://textures/elements/poison.png"),
	"steam" : preload("res://textures/elements/steam.png"),
	
}

var borderSpritesDict:Dictionary = {
	# base elements
	"air" : preload("res://textures/borders/air_border.png"),
	"cold" : preload("res://textures/borders/cold_border.png"),
	"earth" : preload("res://textures/borders/earth_border.png"),
	"fire" : preload("res://textures/borders/fire_border.png"),
	"lightning" : preload("res://textures/borders/lightning_border.png"),
	"water" : preload("res://textures/borders/water_border.png")
}

func get_element_sprite(elementName:String) -> Texture2D:
	if elementSpritesDict.has(elementName):
		return elementSpritesDict[elementName]
	return elementSpritesDict["null"]

func get_border_sprite(elementName:String) -> Texture2D:
	if borderSpritesDict.has(elementName):
		return borderSpritesDict[elementName]
	return borderSpritesDict["air"]
