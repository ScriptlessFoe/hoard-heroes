extends Node
# GlobalSignalBus

signal playfieldActionRequest(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant])
signal enemyDeathSignal(id:int)
signal enemyReachedHoard(id:int)

signal spawnApplierGroup(applierPos:Vector2, area:Array[Vector2i], ele:String, multi:int)

signal endTurnSignal
signal endWaveSignal
signal endGameSignal(isWin:bool)

signal quitToMainMenu
