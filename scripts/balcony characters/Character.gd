extends Node
class_name Character

enum SPELL_INDEX {
	WAVE_AVAILABLE,
	APPLIER_AREA,
	MULTIPLIER
}

@export var characterEnum:GlobalEnums.BalconyCharacters
@export var element:String
@export var color:Color

# the key is the name of the spell
# each array is a struct-like that defines an applier: waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
@export var fullSpellList:Dictionary[String, Array]

# define the name of the starter spell
@export var startSpell:String

@export var maxSpells = 3

# holds list of spell names
var currentSpellList:Array[String] = []
var numCurrentSpells:int:
	get:
		return currentSpellList.size()

func _init() -> void:
	characterEnum = GlobalEnums.BalconyCharacters.FIRE_AERO
	element = "null"
	color = Color.GRAY
	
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

## the format for spells are slightly different than in character definition, with the spell name prepended to the front of the array
## spellName:String, waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
func get_possible_spell_upgrades(waveNumber:int) -> Array[Array]:
	var possibleSpells:Array[Array] = []
	for spellName:String in fullSpellList:
		if spellName == startSpell:
			continue
		var spell:Array = fullSpellList[spellName]
		if waveNumber >= spell[SPELL_INDEX.WAVE_AVAILABLE]:
			var spellDetails:Array
			spellDetails.assign(spell)
			spellDetails.push_front(spellName)
			possibleSpells.append(spellDetails)
	return possibleSpells

func change_current_spell(spellSlot:int, spellName:String) -> void:
	if spellSlot >= maxSpells:
		return
	
	currentSpellList[spellSlot] = spellName

## the format for spells are slightly different than in character definition, with the spell name prepended to the front of the array
## spellName:String, waveAvailable:int, applierArea:Array[Vector2i], multiplier:int
func get_current_spell_details() -> Array[Array]:
	var allSpellDetails:Array[Array]
	for spellName:String in currentSpellList:
		if not fullSpellList.has(spellName):
			continue
		var spellDetails:Array
		spellDetails.assign(fullSpellList[spellName])
		spellDetails.push_front(spellName)
		allSpellDetails.append(spellDetails)
	return allSpellDetails

func init_currentSpellList() -> void:
	currentSpellList.resize(maxSpells)
	currentSpellList[0] = startSpell
