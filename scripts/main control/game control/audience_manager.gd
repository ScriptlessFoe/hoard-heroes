extends Node
class_name AudienceManager

@export var audienceMax:int = 99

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
	var roll:int = randi_range(0, audienceMax)
	# chance of failure dependant on audience count
	if roll >= audienceCount:
		return
	
	# effect depends on amount of audience, higher audience unlocks chance of better effects
	var text:String = ""
	if roll in range(0,5):
		pass
	
	await gameUI.audience_effect_popup(text)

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
