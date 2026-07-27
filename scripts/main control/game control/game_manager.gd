extends Node
class_name GameManager

@onready var playfieldManager:PlayfieldManager = %"Playfield Manager"
@onready var playerManager:PlayerManager = %"Player Manager"
@onready var audienceManager:AudienceManager = %"Audience Manager"
@onready var gameUI:GameUI = %"Game UI"

var endTurnSignal:Signal = GlobalSignalBus.endTurnSignal
var endGameSignal:Signal = GlobalSignalBus.endGameSignal
var closeGameSignal:Signal = GlobalSignalBus.closeGame
var gameLayout:GameLayout

var waveNumber:int
var turnNumber:int
var gameEndTriggered:bool = false

func _ready() -> void:
	waveNumber = 0
	turnNumber = 0
	
	endTurnSignal.connect(_on_end_turn)
	endGameSignal.connect(_on_end_game)
	closeGameSignal.connect(_close_game)

func init_game(gameLay:GameLayout) -> void:
	gameLayout = gameLay
	
	var playArea:Array[Vector2i] = playfieldManager.init_playfield(gameLayout.playfieldRows, gameLayout.playfieldCols)
	await gameUI.hoard_open_close_popup()
	if gameLayout.startingCutscene != TimelineManager.Timelines.NULL:
		await TimelineManager.start_timeline(gameLayout.startingCutscene)
	await playerManager.init_player_manager(gameLayout.startingCharacterNum, gameLayout.startingCharacterOptions)
	audienceManager._init_audience_manager(playArea)
	
	start_next_turn()

func start_next_turn() -> void:
	# do audience effect
	if turnNumber != 0 and waveNumber != 0:
		print("game_manager: awaiting audience effect")
		await audienceManager._on_start_turn()
		await playfieldManager.enemyGenerator.check_enemy_deaths()
		await playfieldManager.update_enemy_visual_positions()
		playfieldManager.check_remaining_enemies()
		gameUI.set_process_unhandled_input(false)
	
	print("wave: ", waveNumber, ", turn: ", turnNumber)
	var turnInfo:Dictionary = gameLayout.get_turn_info(waveNumber, turnNumber)
	
	if turnInfo.has(GameLayout.GameEventMarkers.NEW_CHAR):
		# new characters have priority over timeline start to allow cutscenes directly after adding characters
		print("game_manager: awaiting new character")
		await playerManager.select_balcony_character(gameLayout.totalCharacterOptions)
		await get_tree().process_frame
	
	if turnInfo.has(GameLayout.GameEventMarkers.START_TIMELINE):
		print("game_manager: awaiting timeline")
		var timeline:TimelineManager.Timelines = turnInfo[GameLayout.GameEventMarkers.START_TIMELINE]
		await TimelineManager.start_timeline(timeline)
	
	if turnInfo.has(GameLayout.GameEventMarkers.GAME_END):
		playfieldManager.layoutOver = true
		playfieldManager.check_remaining_enemies()
	
	if turnInfo.has(GameLayout.GameEventMarkers.WAVE_END):
		print("game_manager: awaiting end wave")
		await _on_end_wave()
		return
	
	if turnInfo.has(GameLayout.GameEventMarkers.CHAR_UPGRADE):
		print("game_manager: awaiting character upgrade")
		var num:int = turnInfo[GameLayout.GameEventMarkers.CHAR_UPGRADE]
		for _i in range(num):
			await playerManager.select_character_upgrade(waveNumber)
			await get_tree().process_frame
	
	if turnInfo.has(GameLayout.GameEventMarkers.SPAWN_ENEMY):
		print("game_manager: awaiting spawn enemy")
		var info:Dictionary = turnInfo[GameLayout.GameEventMarkers.SPAWN_ENEMY]
		if info.has("value") and info.has("type"):
			await playfieldManager.spawn_new_enemies(info["value"], info["type"])
		if info.has("value2") and info.has("type2"):
			await playfieldManager.spawn_new_enemies(info["value2"], info["type2"])
		if info.has("value3") and info.has("type3"):
			await playfieldManager.spawn_new_enemies(info["value3"], info["type3"])
	
	# carry out first wave completely automatically
	if waveNumber == 0:
		turnNumber += 1
		start_next_turn()
		return
	
	playerManager._on_start_turn()
	await gameUI._on_start_turn()


# signal funcs
func _on_end_turn() -> void:
	await gameUI._on_end_turn(turnNumber)
	
	await playfieldManager._on_end_turn()
	
	turnNumber += 1
	start_next_turn()

func _on_end_wave() -> void:
	await gameUI._on_end_wave(waveNumber)
	await gameUI._on_end_turn(-1) # fix end turn button label
	
	waveNumber += 1
	turnNumber = 0
	start_next_turn()

func _on_end_game(isWin:bool) -> void:
	if gameEndTriggered:
		return
	gameEndTriggered = true
	if isWin and gameLayout.endingCutscene != TimelineManager.Timelines.NULL:
		await TimelineManager.start_timeline(gameLayout.endingCutscene)
	await gameUI.game_over_prompt(isWin)
	_close_game()

func _close_game() -> void:
	GlobalSignalBus.quitToMainMenu.emit()
	queue_free()
