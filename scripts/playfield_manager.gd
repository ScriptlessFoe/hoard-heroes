extends Node

@onready var gridGenerator:GridGenerator = %"Grid Generator"
@onready var button:Button = %Button

func _ready() -> void:
	gridGenerator.set_button(button)
	gridGenerator.make_default_grid()
