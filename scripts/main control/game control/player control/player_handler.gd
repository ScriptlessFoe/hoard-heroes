extends Node
class_name PlayerManager

@onready var balconyVisualController:BalconyVisualController = %"Balcony Visual Controller"

func _ready() -> void:
	balconyVisualController.set_balcony_character(balconyVisualController.Balcony.TOP, GlobalEnums.BalconyCharacters.FIRE_AERO)
	balconyVisualController.set_balcony_character(balconyVisualController.Balcony.MID, GlobalEnums.BalconyCharacters.WATER_SHRIMP)

# signals
func _on_end_wave(waveNumber:int) -> void:
	waveNumber = waveNumber
	pass

func _on_end_turn() -> void:
	pass
