extends Node

@export var gameManagerScene:PackedScene
@export var mainMenuScene:PackedScene

var gameManager:GameManager
var mainMenu:MainMenu

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalSignalBus.quitToMainMenu.connect(_on_quit_to_main_menu)
	
	Dialogic.start("test-timeline")
	await Dialogic.timeline_ended
	
	init_main_menu()

func init_main_menu() -> void:	
	mainMenu = mainMenuScene.instantiate()
	add_child(mainMenu)
	
	mainMenu.startButtonSignal.connect(_on_start_button_pressed)
	mainMenu.galleryButtonSignal.connect(_on_gallery_button_pressed)
	mainMenu.creditsButtonSignal.connect(_on_credits_button_pressed)

func choose_game_layout() -> GameLayout:
	return GameLayout_Full.new()

func _on_quit_to_main_menu() -> void:
	gameManager = null
	init_main_menu()

func _on_start_button_pressed() -> void: # move these button thingies to the main_menu node to allow for sub menus
	mainMenu.queue_free()
	mainMenu = null
	
	var gameLayout:GameLayout = choose_game_layout()
	gameManager = gameManagerScene.instantiate()
	add_child(gameManager)
	gameManager.init_game(gameLayout)

func _on_gallery_button_pressed() -> void:
	pass

func _on_credits_button_pressed() -> void:
	pass
