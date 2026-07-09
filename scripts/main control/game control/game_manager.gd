extends Node
class_name GameManager

@onready var playfieldManager:PlayfieldManager = %"Playfield Manager"
@onready var playerManager:PlayerManager = %"Player Manager"
@onready var gameUI:GameUI = %"Game UI"

var endTurnSignal:Signal = GlobalSignalBus.endTurnSignal
var endWaveSignal:Signal = GlobalSignalBus.endWaveSignal
var endGameSingal:Signal = GlobalSignalBus.endGameSignal
var gameLayout:GameLayout

var waveNumber:int
var turnNumber:int

func _ready() -> void:
	waveNumber = 0
	turnNumber = 0
	
	endTurnSignal.connect(_on_end_turn)
	endWaveSignal.connect(_on_end_wave)
	endGameSingal.connect(_on_end_game)

func init_game(gameLay:GameLayout) -> void:
	gameLayout = gameLay
	
	playfieldManager.init_playfield(gameLayout.playfieldRows, gameLayout.playfieldCols)
	playerManager.init_player_manager(gameLayout.startingCharacterNum, gameLayout.startingCharacterOptions)
	
	start_next_turn()

func start_next_turn() -> void:
	print("wave: ", waveNumber, ", turn: ", turnNumber)
	var turnInfo:Dictionary = gameLayout.get_turn_info(waveNumber, turnNumber)
	if turnInfo.has(GameLayout.GameEventMarkers.GAME_END):
		playfieldManager.layoutOver = true
		return
	if turnInfo.has(GameLayout.GameEventMarkers.WAVE_END):
		GlobalSignalBus.endWaveSignal.emit()
		return
	if turnInfo.has(GameLayout.GameEventMarkers.NEW_CHAR):
		var num:int = turnInfo[GameLayout.GameEventMarkers.NEW_CHAR]
		for _i in range(num):
			await playerManager.select_balcony_character(gameLayout.totalCharacterOptions)
			await get_tree().process_frame
	if turnInfo.has(GameLayout.GameEventMarkers.CHAR_UPGRADE):
		var num:int = turnInfo[GameLayout.GameEventMarkers.CHAR_UPGRADE]
		for _i in range(num):
			await playerManager.select_character_upgrade(waveNumber)
			await get_tree().process_frame
	if turnInfo.has(GameLayout.GameEventMarkers.SPAWN_ENEMY):
		var info:Dictionary = turnInfo[GameLayout.GameEventMarkers.SPAWN_ENEMY]
		if info.has("value") and info.has("type"):
			playfieldManager.spawn_new_enemies(info["value"])


# signal funcs
func _on_end_turn() -> void:
	playfieldManager._on_end_turn()
	playerManager._on_end_turn()
	
	turnNumber += 1
	start_next_turn()

func _on_end_wave() -> void:
	waveNumber += 1
	turnNumber = 0
	
	playerManager._on_end_wave(waveNumber)
	
	start_next_turn()

func _on_end_game(isWin:bool) -> void:
	await gameUI.game_over_prompt(isWin)
	GlobalSignalBus.quitToMainMenu.emit()
	queue_free()
