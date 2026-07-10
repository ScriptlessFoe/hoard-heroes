extends Node
class_name AudienceManager

@onready var gameUI:GameUI = %"Game UI"

@onready var audienceSpriteSpawner:AudienceSpriteSpawner = %"Audience Sprite Spawner"

var audienceCount:int

func _ready() -> void:
	audienceCount = 0
	GlobalSignalBus.changeAudience.connect(_on_audience_change)

func _on_audience_change(num:int) -> void:
	audienceCount += num
	clamp(audienceCount, 0, 100)
	
	for _i in range(abs(num)):
		if num > 0:
			audienceSpriteSpawner.add_audience_member()
		else:
			pass
	
	gameUI.update_audience_count(audienceCount)
