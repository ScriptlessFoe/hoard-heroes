extends Node

@onready var playfieldManager:PlayfieldManager = %"Playfield Manager"
@onready var playerManager:PlayerManager = %"Player Handler"

var endTurnSignal:Signal = GlobalSignalBus.endTurnSignal
var waveNumber:int
var turnNumber:int

func _ready() -> void:
	waveNumber = 0
	turnNumber = 0
	
	endTurnSignal.connect(_on_end_turn)

func _on_end_turn() -> void:
	playfieldManager._on_end_turn()
	
	turnNumber += 1
