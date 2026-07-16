extends Resource
class_name CharacterNameDict

@export var nameDict:Dictionary[Variant, String] = {
	# balcony characters
	GlobalEnums.BalconyCharacters.FIRE_AERO : "Aerodyna",
	GlobalEnums.BalconyCharacters.EARTH_FLICKER : "Flicker",
	GlobalEnums.BalconyCharacters.LIGHTNING_KRIOS : "Krios",
	GlobalEnums.BalconyCharacters.COLD_PENGUIN : "Penguin",
	GlobalEnums.BalconyCharacters.WATER_SHRIMP : "Shrimp",
	GlobalEnums.BalconyCharacters.AIR_STREAM : "Stream",
}

@export var scriptDict:Dictionary[GlobalEnums.BalconyCharacters, GDScript] = {
	GlobalEnums.BalconyCharacters.FIRE_AERO : CharacterFireAero,
	GlobalEnums.BalconyCharacters.EARTH_FLICKER : CharacterEarthFlicker,
	GlobalEnums.BalconyCharacters.LIGHTNING_KRIOS : CharacterLightningKrios,
	GlobalEnums.BalconyCharacters.COLD_PENGUIN : CharacterColdPenguin,
	GlobalEnums.BalconyCharacters.WATER_SHRIMP : CharacterWaterShrimp,
	GlobalEnums.BalconyCharacters.AIR_STREAM : CharacterAirStream,
}

func get_character_name(character) -> String:
	if nameDict.has(character):
		return nameDict[character]
	return ""

func get_character_script(character:GlobalEnums.BalconyCharacters) -> GDScript:
	if scriptDict.has(character):
		return scriptDict[character]
	return CharacterFireAero
