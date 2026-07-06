extends Node

@onready var shieldBar:HealthBar = %HealthBar

@export var startShields:int = 5

var shieldNumber:int

func _ready() -> void:
	GlobalSignalBus.enemyReachedHoard.connect(_on_enemy_reached_hoard)
	
	shieldNumber = startShields
	shieldBar.init_health_bar(startShields)

func reduce_shield(num:int) -> void:
	shieldNumber -= num
	
	if shieldNumber < 0:
		GlobalSignalBus.endGameSignal.emit()
	
	shieldBar.update_health_bar(shieldNumber, startShields)

func increase_shield(num:int) -> void:
	shieldNumber += num
	shieldBar.update_health_bar(shieldNumber, startShields)

func _on_enemy_reached_hoard(_id:int) -> void:
	reduce_shield(1)
