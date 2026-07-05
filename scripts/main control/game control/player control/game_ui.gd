extends Control

@onready var endTurnButton:Button = %"End turn button"

func _on_end_turn_button_pressed() -> void:
	GlobalSignalBus.endTurnSignal.emit()

func _on_spawn_fire_appliers_button_down() -> void:
	var area:Array[Vector2i] = [Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1)]
	GlobalSignalBus.spawnApplierGroup.emit(get_global_mouse_position(), area, "fire", 1)

func _on_spawn_water_appliers_button_down() -> void:
	var area:Array[Vector2i] = [Vector2i(0, 0), Vector2i(0, 1), Vector2i(0, -1)]
	GlobalSignalBus.spawnApplierGroup.emit(get_global_mouse_position(), area, "water", 1)
