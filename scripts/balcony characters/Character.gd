extends Node
class_name Character

enum SPELL_INDEX {
	WAVE_AVAILABLE,
	APPLIER_AREA,
	MULTIPLIER
}

@export var characterEnum:GlobalEnums.BalconyCharacters
@export var element:String

# the key is the name of the spell
# each array is a struct-like that defines an applier: waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
@export var fullSpellList:Dictionary[String, Array]

# define the name of the starter spell
@export var startSpell:String

@export var maxSpells = 3

var currentSpellList:Array[String] = [
	# holds list of spell names
]

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.FIRE_AERO
	element = "null"
	
	startSpell = "Basic Element"
	fullSpellList = {
		"Basic Element" : [
			# waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
			0,
			[Vector2i(0,0)],
			1
		]
	}
	
	init_currentSpellList()

func get_possible_spell_upgrades(waveNumber:int) -> Dictionary[String, Array]:
	var possibleSpells:Dictionary[String, Array] = {}
	for spellName:String in fullSpellList:
		if spellName == startSpell:
			continue
		var spell:Array = fullSpellList[spellName]
		if waveNumber >= spell[SPELL_INDEX.WAVE_AVAILABLE]:
			possibleSpells.set(spellName, spell)
	return possibleSpells

func change_current_spell(spellSlot:int, spellName:String) -> void:
	if spellSlot >= maxSpells:
		return
	
	currentSpellList[spellSlot] = spellName

func init_currentSpellList() -> void:
	currentSpellList.resize(maxSpells)
	currentSpellList[0] = startSpell
