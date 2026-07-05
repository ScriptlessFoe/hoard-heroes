extends Node
class_name BalconyCharacterHandler

@onready var visualController:BalconyVisualController = %"Balcony Visual Controller"

func _ready() -> void:
	visualController.set_balcony_character(visualController.Balcony.TOP, GlobalEnums.BalconyCharacters.FIRE_AERO)
	visualController.set_balcony_character(visualController.Balcony.MID, GlobalEnums.BalconyCharacters.WATER_SHRIMP)
