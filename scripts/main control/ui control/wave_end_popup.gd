extends Control
class_name UI_EndWavePopup

@onready var panel:Anim_SlideFromEdge = %PanelContainer
@onready var label:Label = %Label

func _ready() -> void:
	hide()

func open_panel(waveNumber:int) -> void:
	set_process_unhandled_input(true)
	label.text = "End of Wave " + str(waveNumber)
	show()
	panel.slide_in()
	await panel.tween.finished
	await get_tree().create_timer(0.7).timeout

func close_panel() -> void:
	panel.slide_out()
	panel.tween.tween_callback(func(): hide())
	await panel.tween.finished
	set_process_unhandled_input(false)
