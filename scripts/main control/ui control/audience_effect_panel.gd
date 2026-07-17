extends Control
class_name UI_AudienceEffectPopup

@onready var panel:Anim_SlideFromEdge = %PanelContainer
@onready var label:Label = %Label

func _ready() -> void:
	hide()

func open_panel(text:String) -> void:
	set_process_unhandled_input(true)
	label.text = text
	show()
	panel.slide_in()
	await panel.tween.finished
	await get_tree().create_timer(1.0).timeout

func close_panel() -> void:
	panel.slide_out()
	panel.tween.tween_callback(func(): hide())
	await panel.tween.finished
	set_process_unhandled_input(false)
