extends Node
class_name AudienceManager

enum Effects {
	HEALTH_RECOVERY,
	PUSHBACK_1,
	PUSHBACK_2,
	DAMAGE_3,
	DAMAGE_5,
	MULTI_DOUBLE
}

@export var audienceMax:int = 99
@export var audienceEffectDict:Dictionary[int, Effects] = {
	0: Effects.MULTI_DOUBLE,
	1: Effects.DAMAGE_3,
	2: Effects.DAMAGE_3,
	3: Effects.DAMAGE_3,
	4: Effects.DAMAGE_3,
	5: Effects.DAMAGE_3,
	6: Effects.DAMAGE_3,
	7: Effects.DAMAGE_3,
	8: Effects.DAMAGE_3,
	9: Effects.DAMAGE_3,
	10: Effects.DAMAGE_3,
	11: Effects.DAMAGE_3,
	12: Effects.DAMAGE_3,
	13: Effects.DAMAGE_3,
	14: Effects.DAMAGE_3,
	15: Effects.DAMAGE_3,
	16: Effects.DAMAGE_3,
	17: Effects.DAMAGE_3,
	18: Effects.DAMAGE_3,
	19: Effects.DAMAGE_3,
	20: Effects.DAMAGE_3,
	21: Effects.DAMAGE_3,
	22: Effects.DAMAGE_3,
	23: Effects.DAMAGE_3,
	24: Effects.DAMAGE_3,
	25: Effects.DAMAGE_3,
	26: Effects.DAMAGE_3,
	27: Effects.DAMAGE_3,
	28: Effects.DAMAGE_3,
	29: Effects.DAMAGE_3,
	30: Effects.DAMAGE_3,
	31: Effects.DAMAGE_3,
	32: Effects.DAMAGE_3,
	33: Effects.DAMAGE_3,
	34: Effects.DAMAGE_3,
	35: Effects.DAMAGE_3,
	36: Effects.DAMAGE_3,
	37: Effects.DAMAGE_3,
	38: Effects.DAMAGE_3,
	39: Effects.DAMAGE_3,
	40: Effects.DAMAGE_3,
	41: Effects.DAMAGE_3,
	42: Effects.DAMAGE_3,
	43: Effects.DAMAGE_3,
	44: Effects.DAMAGE_3,
	45: Effects.DAMAGE_3,
	46: Effects.DAMAGE_3,
	47: Effects.DAMAGE_3,
	48: Effects.DAMAGE_3,
	49: Effects.DAMAGE_3,
	50: Effects.DAMAGE_3,
	51: Effects.DAMAGE_3,
	52: Effects.DAMAGE_3,
	53: Effects.DAMAGE_3,
	54: Effects.DAMAGE_3,
	55: Effects.DAMAGE_3,
	56: Effects.DAMAGE_3,
	57: Effects.DAMAGE_3,
	58: Effects.DAMAGE_3,
	59: Effects.DAMAGE_3,
	60: Effects.DAMAGE_3,
	61: Effects.DAMAGE_3,
	62: Effects.DAMAGE_3,
	63: Effects.DAMAGE_3,
	64: Effects.DAMAGE_3,
	65: Effects.DAMAGE_3,
	66: Effects.DAMAGE_3,
	67: Effects.DAMAGE_3,
	68: Effects.DAMAGE_3,
	69: Effects.DAMAGE_3,
	70: Effects.DAMAGE_3,
	71: Effects.DAMAGE_3,
	72: Effects.DAMAGE_3,
	73: Effects.DAMAGE_3,
	74: Effects.DAMAGE_3,
	75: Effects.DAMAGE_3,
	76: Effects.DAMAGE_3,
	77: Effects.DAMAGE_3,
	78: Effects.DAMAGE_3,
	79: Effects.DAMAGE_3,
	80: Effects.DAMAGE_3,
	81: Effects.DAMAGE_3,
	82: Effects.DAMAGE_3,
	83: Effects.DAMAGE_3,
	84: Effects.DAMAGE_3,
	85: Effects.DAMAGE_3,
	86: Effects.DAMAGE_3,
	87: Effects.DAMAGE_3,
	88: Effects.DAMAGE_3,
	89: Effects.DAMAGE_3,
	90: Effects.DAMAGE_3,
	91: Effects.DAMAGE_3,
	92: Effects.DAMAGE_3,
	93: Effects.DAMAGE_3,
	94: Effects.DAMAGE_3,
	95: Effects.DAMAGE_3,
	96: Effects.DAMAGE_3,
	97: Effects.DAMAGE_3,
	98: Effects.DAMAGE_3,
	99: Effects.DAMAGE_3,
}

@onready var gameUI:GameUI = %"Game UI"

@onready var audienceSpriteSpawner:AudienceSpriteSpawner = %"Audience Sprite Spawner"

var playArea:Array[Vector2i]
var audienceCount:int

func _ready() -> void:
	audienceCount = 0
	GlobalSignalBus.changeAudience.connect(_on_audience_change)

func _init_audience_manager(area:Array[Vector2i]) -> void:
	playArea = area

func roll_audience_effect() -> void:
	# roll 1 of 100 values
	var roll:int = 0 #randi_range(0, audienceMax) TODO
	# chance of failure dependant on audience count
	if roll >= audienceCount:
		return
	
	# effect depends on amount of audience, higher audience unlocks chance of better effects
	var text:String = ""
	var effect:Effects = audienceEffectDict[roll]
	match effect:
		Effects.HEALTH_RECOVERY:
			text = health_recovery()
		Effects.PUSHBACK_1:
			text = push_back_enemies(1)
		Effects.PUSHBACK_2:
			text = push_back_enemies(2)
		Effects.DAMAGE_3:
			text = deal_damage_all_enemies(3)
		Effects.DAMAGE_5:
			text = deal_damage_all_enemies(5)
		Effects.MULTI_DOUBLE:
			text = double_spell_multiplier()
	
	await gameUI.audience_effect_popup(text)

# effect functions
func health_recovery() -> String:
	GlobalSignalBus.recoverHoard.emit()
	return "Recover 1 Hoard Health"

func push_back_enemies(tiles:int) -> String:
	var tags:Dictionary[String, Variant] = {
		"location" : Vector2i(0, 0),
		"area" : playArea,
		"value" : Vector2i(tiles, 0)
	}
	GlobalSignalBus.playfieldActionRequest.emit(GlobalEnums.Target.AREA, GlobalEnums.Type.MOVE, tags)
	return "Push Back Enemies " + str(tiles) + " Tile(s)"

func deal_damage_all_enemies(damage:int) -> String:
	var tags:Dictionary[String, Variant] = {
		"location" : Vector2i(0, 0),
		"area" : playArea,
		"value" : damage
	}
	GlobalSignalBus.playfieldActionRequest.emit(GlobalEnums.Target.AREA, GlobalEnums.Type.DAMAGE, tags)
	return "Deal " + str(damage) + " Damage to All Enemies"

func double_spell_multiplier() -> String:
	GlobalSignalBus.activateBonusMulti.emit(2)
	return "Double Next Spell Multiplier"

# signals
func _on_start_turn() -> void:
	await roll_audience_effect()

func _on_audience_change(num:int) -> void:
	audienceCount += num
	audienceCount = clamp(audienceCount, 0, audienceMax)
	
	for _i in range(abs(num)):
		if num > 0:
			audienceSpriteSpawner.add_audience_member()
		else:
			audienceSpriteSpawner.remove_audience_member()
	
	gameUI.update_audience_count(audienceCount)
