extends Control
class_name PauseMenu

@onready var pausePanel:Anim_SlideFromEdge = %"Pause Panel"
@onready var resumeButton:Button = %Resume
@onready var optionsButton:Button = %Options
@onready var exitGameButton:Button = %"Exit Game"

@onready var confirmPanel:Anim_SlideFromEdge = %"Confirm Panel"
@onready var yesButton:Button = %Yes
@onready var noButton:Button = %No

func _ready() -> void:
	resumeButton.pressed.connect(_on_resume_button_pressed)
	optionsButton.pressed.connect(_on_options_button_pressed)
	exitGameButton.pressed.connect(_on_exit_game_button_pressed)
	yesButton.pressed.connect(_on_yes_button_pressed)
	noButton.pressed.connect(_on_no_button_pressed)

func _on_pause_button_pressed() -> void:
	get_tree().paused = true
	show()
	pausePanel.slide_in()

func _on_resume_button_pressed() -> void:
	pausePanel.slide_out()
	await pausePanel.tween.finished
	hide()
	get_tree().paused = false

func _on_options_button_pressed() -> void:
	GlobalSignalBus.openOptions.emit()

func _on_exit_game_button_pressed() -> void:
	pausePanel.slide_out()
	await pausePanel.tween.finished
	pausePanel.hide()
	confirmPanel.show()
	confirmPanel.slide_in()

func _on_no_button_pressed() -> void:
	confirmPanel.slide_out()
	await confirmPanel.tween.finished
	confirmPanel.hide()
	pausePanel.show()
	pausePanel.slide_in()

func _on_yes_button_pressed() -> void:
	confirmPanel.slide_out()
	hide()
	get_tree().paused = false
	GlobalSignalBus.closeGame.emit()
