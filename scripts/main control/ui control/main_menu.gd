extends Control
class_name MainMenu

# home panel
@onready var homePanel:Anim_SlideFromEdge = %Home
@onready var startButton:Button = %StartBut
@onready var galleryButton:Button = %GalleryBut
@onready var creditsButton:Button = %CreditsBut

# start button panel
@onready var gameSelectPanel:Anim_SlideFromEdge = %"Game Selection"
@onready var rehearsal1Button:Button = %"Rehearsal 1"
@onready var rehearsal2Button:Button = %"Rehearsal 2"
@onready var rehearsal3Button:Button = %"Rehearsal 3"
@onready var showtimeButton:Button = %Showtime
@onready var gameSelectBackButton:Button = %Back

var galleryButtonSignal:Signal
var creditsButtonSignal:Signal

signal gameSelectionSignal(gameLayout:GameLayout)

func _ready() -> void:
	galleryButtonSignal = galleryButton.pressed
	creditsButtonSignal = creditsButton.pressed
	
	startButton.pressed.connect(_on_startButton_pressed)
	gameSelectBackButton.pressed.connect(_on_gameSelectBackButton_pressed)
	rehearsal1Button.pressed.connect(_on_rehearsal1Button_pressed)
	rehearsal2Button.pressed.connect(_on_rehearsal2Button_pressed)
	rehearsal3Button.pressed.connect(_on_rehearsal3Button_pressed)
	showtimeButton.pressed.connect(_on_showtimeButton_pressed)
	
	homePanel.slide_in()

# signals
func _on_startButton_pressed() -> void:
	homePanel.slide_out()
	await homePanel.tween.finished
	gameSelectPanel.slide_in()

func _on_gameSelectBackButton_pressed() -> void:
	gameSelectPanel.slide_out()
	await gameSelectPanel.tween.finished
	homePanel.slide_in()

func _on_rehearsal1Button_pressed() -> void:
	gameSelectionSignal.emit(GameLayout_Rehearsal1.new())
	queue_free()

func _on_rehearsal2Button_pressed() -> void:
	gameSelectionSignal.emit(GameLayout_Rehearsal2.new())
	queue_free()

func _on_rehearsal3Button_pressed() -> void:
	gameSelectionSignal.emit(GameLayout_Rehearsal3.new())
	queue_free()

func _on_showtimeButton_pressed() -> void:
	gameSelectionSignal.emit(GameLayout_Full.new())
	queue_free()
