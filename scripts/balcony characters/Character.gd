extends Node
class_name Character

@export var characterEnum:GlobalEnums.BalconyCharacters
@export var element:String

@export var fullSpellList:Array[Array] = [
	# each sub array is a struct-like that defines an applier: waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
]

var currentSpellList:Array[Array] = [
	# each sub array is a struct-like that defines an applier: waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
]

func _init() -> void:
	pass

func get_possible_spell_upgrades(waveNumber:int) -> Array[Array]:
	return [[]]

func change_current_spell(spellSlot:int, spellIndex:int) -> void:
	pass
