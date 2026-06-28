extends Node
# GlobalSignalBus

signal globalActionRequest(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant])
signal enemyDeathSignal(id:int)
