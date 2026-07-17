extends Control

@onready var panel:Anim_SlideFromEdge = %TextureRect
@onready var healthBar:HealthBar = %HealthBar

@export var startHealth:int = 5

var hoardHealth:int

var endGameSignalSent:bool = false

func _ready() -> void:
	GlobalSignalBus.enemyReachedHoard.connect(_on_enemy_reached_hoard)
	GlobalSignalBus.recoverHoard.connect(_on_recover_health)
	
	hoardHealth = startHealth
	healthBar.init_health_bar(startHealth)
	healthBar.change_font_size(25)
	
	panel.slide_in()

func reduce_health(num:int) -> void:
	hoardHealth -= num
	
	if hoardHealth <= 0 and not endGameSignalSent:
		GlobalSignalBus.endGameSignal.emit(false)
		endGameSignalSent = true
	
	healthBar.update_health_bar(hoardHealth, startHealth)

func increase_health(num:int) -> void:
	hoardHealth += num
	clamp(hoardHealth, 0, startHealth)
	healthBar.update_health_bar(hoardHealth, startHealth)

# signals
func _on_enemy_reached_hoard(_id:int) -> void:
	reduce_health(1)

func _on_recover_health() -> void:
	increase_health(1)
