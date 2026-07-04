extends Control

@onready var endTurnButton:Button = %"End turn button"

func _on_end_turn_button_pressed() -> void:
	GlobalSignalBus.endTurnSignal.emit()

func _on_spawn_fire_appliers_button_down() -> void:
	var apps:Dictionary[Vector2i, String] = {Vector2i(0, 0):"fire", Vector2i(1, 0):"fire", Vector2i(0, 1):"fire"}
	GlobalSignalBus.spawnApplierGroup.emit(get_global_mouse_position(), apps)

func _on_spawn_water_appliers_button_down() -> void:
	var apps:Dictionary[Vector2i, String] = {Vector2i(0, 0):"water", Vector2i(0, 1):"water", Vector2i(0, -1):"water"}
	GlobalSignalBus.spawnApplierGroup.emit(get_global_mouse_position(), apps)
