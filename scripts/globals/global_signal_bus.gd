extends Node
# GlobalSignalBus

signal playfieldActionRequest(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant])
signal enemyDeathSignal(id:int)
signal enemyReachedHoard(id:int)

signal spawnApplierGroup(area:Array[Vector2i], ele:String, multi:int)
signal placedApplierGroup(isPlaced:bool)

signal endTurnSignal
signal endGameSignal(isWin:bool)

signal changeAudience(num:int)

signal quitToMainMenu
