extends Node

@export var gameManagerScene:PackedScene
@export var mainMenuScene:PackedScene
@export var galleryScene:PackedScene

var gameManager:GameManager
var mainMenu:MainMenu
var gallery:Gallery

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalSignalBus.quitToMainMenu.connect(_on_quit_to_main_menu)
	
	init_main_menu()

func init_main_menu() -> void:	
	mainMenu = mainMenuScene.instantiate()
	add_child(mainMenu)
	
	mainMenu.galleryButtonSignal.connect(_on_gallery_button_pressed)
	mainMenu.gameSelectionSignal.connect(_on_game_selected)

func _on_quit_to_main_menu() -> void:
	gameManager = null
	gallery = null
	init_main_menu()

func _on_game_selected(gameLayout:GameLayout) -> void: # move these button thingies to the main_menu node to allow for sub menus
	mainMenu.queue_free()
	mainMenu = null
	
	gameManager = gameManagerScene.instantiate()
	add_child(gameManager)
	gameManager.init_game(gameLayout)

func _on_gallery_button_pressed() -> void:
	mainMenu.queue_free()
	mainMenu = null
	
	gallery = galleryScene.instantiate()
	add_child(gallery)
