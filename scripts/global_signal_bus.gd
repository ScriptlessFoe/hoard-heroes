extends Node
# GlobalSignalBus

signal globalActionRequest(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant])
signal enemyDeathSignal(id:int)
signal endTurnSignal
signal spawnApplierGroup(applierPos:Vector2, apps:Dictionary[Vector2i, String])
signal enemyReachedHoard(id:int)
