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

@export var audienceMax:int = 199
@export var audienceEffectDict:Dictionary[int, Effects] = {
	0: Effects.MULTI_DOUBLE, # TODO
	1: Effects.DAMAGE_3,
	2: Effects.DAMAGE_3,
	3: Effects.DAMAGE_5, #five
	4: Effects.DAMAGE_3,
	5: Effects.DAMAGE_3,
	6: Effects.DAMAGE_5, #five
	7: Effects.DAMAGE_3,
	8: Effects.DAMAGE_3,
	9: Effects.PUSHBACK_1, 
	10: Effects.PUSHBACK_1,
	11: Effects.PUSHBACK_1,
	12: Effects.PUSHBACK_1,
	13: Effects.PUSHBACK_1,
	14: Effects.DAMAGE_3,
	15: Effects.MULTI_DOUBLE,
	16: Effects.DAMAGE_3,
	17: Effects.MULTI_DOUBLE,
	18: Effects.DAMAGE_3,
	19: Effects.MULTI_DOUBLE,
	20: Effects.HEALTH_RECOVERY,
	21: Effects.MULTI_DOUBLE,
	22: Effects.DAMAGE_3,
	23: Effects.MULTI_DOUBLE,
	24: Effects.DAMAGE_3,
	25: Effects.DAMAGE_5, #five
	26: Effects.PUSHBACK_2,
	27: Effects.PUSHBACK_2,
	28: Effects.PUSHBACK_1,
	29: Effects.PUSHBACK_1,
	30: Effects.HEALTH_RECOVERY,
	31: Effects.MULTI_DOUBLE,
	32: Effects.MULTI_DOUBLE,
	33: Effects.PUSHBACK_1,
	34: Effects.DAMAGE_3,
	35: Effects.DAMAGE_3, 
	36: Effects.DAMAGE_3, 
	37: Effects.DAMAGE_5, #five
	38: Effects.DAMAGE_5, #five
	39: Effects.DAMAGE_5, #five
	40: Effects.HEALTH_RECOVERY,
	41: Effects.DAMAGE_3,
	42: Effects.PUSHBACK_1,
	43: Effects.DAMAGE_3,
	44: Effects.PUSHBACK_2,
	45: Effects.DAMAGE_3,
	46: Effects.PUSHBACK_1,
	47: Effects.MULTI_DOUBLE,
	48: Effects.PUSHBACK_2,
	49: Effects.MULTI_DOUBLE,
	50: Effects.HEALTH_RECOVERY,
	51: Effects.DAMAGE_3,
	52: Effects.PUSHBACK_1,
	53: Effects.DAMAGE_3,
	54: Effects.PUSHBACK_2,
	55: Effects.DAMAGE_3,
	56: Effects.PUSHBACK_1,
	57: Effects.MULTI_DOUBLE,
	58: Effects.PUSHBACK_2,
	59: Effects.MULTI_DOUBLE,
	60: Effects.HEALTH_RECOVERY,
	61: Effects.PUSHBACK_1,
	62: Effects.DAMAGE_3,
	63: Effects.PUSHBACK_1,
	64: Effects.DAMAGE_5, #five
	65: Effects.PUSHBACK_1,
	66: Effects.DAMAGE_3,
	67: Effects.PUSHBACK_2,
	68: Effects.DAMAGE_5, #five
	69: Effects.PUSHBACK_2,
	70: Effects.HEALTH_RECOVERY,
	71: Effects.PUSHBACK_1,
	72: Effects.PUSHBACK_1,
	73: Effects.PUSHBACK_1,
	74: Effects.PUSHBACK_1,
	75: Effects.MULTI_DOUBLE,
	76: Effects.DAMAGE_3,
	77: Effects.DAMAGE_3,
	78: Effects.DAMAGE_3,
	79: Effects.DAMAGE_3,
	80: Effects.HEALTH_RECOVERY,
	81: Effects.DAMAGE_3,
	82: Effects.DAMAGE_3,
	83: Effects.DAMAGE_5, #five
	84: Effects.DAMAGE_5, #five
	85: Effects.MULTI_DOUBLE,
	86: Effects.PUSHBACK_2,
	87: Effects.PUSHBACK_2,
	88: Effects.PUSHBACK_2,
	89: Effects.PUSHBACK_2,
	90: Effects.HEALTH_RECOVERY,
	91: Effects.DAMAGE_5, # five
	92: Effects.DAMAGE_5, #five
	93: Effects.DAMAGE_5, #five
	94: Effects.DAMAGE_5, #five
	95: Effects.DAMAGE_5, #five
	96: Effects.MULTI_DOUBLE,
	97: Effects.MULTI_DOUBLE,
	98: Effects.MULTI_DOUBLE,
	99: Effects.HEALTH_RECOVERY,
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
	# roll 1 of 200 values
	var roll:int = randi_range(0, audienceMax) 
	# chance of failure dependant on audience count
	if roll >= audienceCount:
		return
	
	# effect depends on amount of audience, higher audience unlocks chance of better effects
	var text:String = ""
	var effect:Effects = audienceEffectDict[roll%100]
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
	if effect == Effects.HEALTH_RECOVERY:
		await gameUI.hoard_open_close_popup()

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
	num = clamp(num, 0, max(audienceMax - audienceCount, 0))
	audienceCount += num
	
	
	for _i in range(abs(num)):
		if num > 0:
			audienceSpriteSpawner.add_audience_member()
		else:
			audienceSpriteSpawner.remove_audience_member()
	
	gameUI.update_audience_count(audienceCount)
