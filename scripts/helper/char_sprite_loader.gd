extends Resource
class_name CharacterSpriteLoader

enum SpriteType {
	BALCONY_DEFAULT,
	BALCONY_CASTING,
	PORTRAIT_DEFAULT
}

var characterSpritesDict:Dictionary[GlobalEnums.BalconyCharacters, Dictionary] = {
	GlobalEnums.BalconyCharacters.FIRE_AERO : {
		SpriteType.BALCONY_DEFAULT : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.BALCONY_CASTING : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.PORTRAIT_DEFAULT : preload("res://textures/borders/fire_border.png")
	},
	
	GlobalEnums.BalconyCharacters.EARTH_FLICKER : {
		SpriteType.BALCONY_DEFAULT : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.BALCONY_CASTING : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.PORTRAIT_DEFAULT : preload("res://textures/borders/earth_border.png")
	},
	
	GlobalEnums.BalconyCharacters.LIGHTNING_KRIOS : {
		SpriteType.BALCONY_DEFAULT : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.BALCONY_CASTING : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.PORTRAIT_DEFAULT : preload("res://textures/borders/lightning_border.png")
	},
	
	GlobalEnums.BalconyCharacters.COLD_PENGUIN : {
		SpriteType.BALCONY_DEFAULT : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.BALCONY_CASTING : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.PORTRAIT_DEFAULT : preload("res://textures/borders/cold_border.png")
	},
	
	GlobalEnums.BalconyCharacters.WATER_SHRIMP : {
		SpriteType.BALCONY_DEFAULT : preload("res://textures/balcony sprites/shrimp_placeholder.png"),
		SpriteType.BALCONY_CASTING : preload("res://textures/balcony sprites/shrimp_placeholder.png"),
		SpriteType.PORTRAIT_DEFAULT : preload("res://textures/borders/water_border.png")
	},
	
	GlobalEnums.BalconyCharacters.AIR_STREAM : {
		SpriteType.BALCONY_DEFAULT : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.BALCONY_CASTING : preload("res://textures/balcony sprites/aero_placeholder.png"),
		SpriteType.PORTRAIT_DEFAULT : preload("res://textures/borders/air_border.png")
	}

}

func get_character_sprite(character:GlobalEnums.BalconyCharacters, type:SpriteType) -> Texture2D:
	if characterSpritesDict.has(character):
		return characterSpritesDict[character][type]
	return characterSpritesDict[GlobalEnums.BalconyCharacters.FIRE_AERO][type]
