extends Control
class_name UI_AudienceEffectPopup

@onready var panel:Anim_SlideFromEdge = %PanelContainer
@onready var label:Label = %Label

func _ready() -> void:
	hide()

func open_panel(text:String) -> void:
	label.text = text
	show()
	panel.slide_in()
	await panel.tween.finished

func close_panel() -> void:
	panel.slide_out()
	panel.tween.tween_callback(func(): hide())
	await panel.tween.finished
