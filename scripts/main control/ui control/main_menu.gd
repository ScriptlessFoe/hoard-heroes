extends Control
class_name MainMenu

@onready var panel:Anim_SlideFromEdge = %PanelContainer

@onready var startButton:Button = %StartBut
@onready var galleryButton:Button = %GalleryBut
@onready var creditsButton:Button = %CreditsBut

var startButtonSignal:Signal
var galleryButtonSignal:Signal
var creditsButtonSignal:Signal

func _ready() -> void:
	startButtonSignal = startButton.pressed
	galleryButtonSignal = galleryButton.pressed
	creditsButtonSignal = creditsButton.pressed
	
	panel.slide_in()
