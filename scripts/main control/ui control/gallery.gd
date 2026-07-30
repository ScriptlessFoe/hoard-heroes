extends Control
class_name Gallery

@onready var backButton:Button = %Back

func _ready() -> void:
	backButton.pressed.connect(_on_backButton_pressed)

func _on_backButton_pressed() -> void:
	GlobalSignalBus.quitToMainMenu.emit()
	queue_free()
