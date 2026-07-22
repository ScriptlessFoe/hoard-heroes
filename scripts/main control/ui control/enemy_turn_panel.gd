extends Control
class_name UI_EndTurnPopup

@onready var panel:Anim_SlideFromEdge = %PanelContainer

func _ready() -> void:
	hide()

func open_panel() -> void:
	set_process_unhandled_input(true)
	show()
	panel.slide_in()
	await panel.tween.finished

func close_panel() -> void:
	panel.slide_out()
	panel.tween.tween_callback(func(): hide())
	await panel.tween.finished

func unblock_input() -> void:
	set_process_unhandled_input(false)
