extends Node
# GlobalSignalBus

# main signals
signal playfieldActionRequest(target:GlobalEnums.Target, type:GlobalEnums.Type, tags:Dictionary[String, Variant])
signal enemyDeathSignal(id:int)
signal enemyReachedHoard(id:int)

# applier group signals
signal spawnApplierGroup(area:Array[Vector2i], ele:String, multi:int, loc:GlobalEnums.BalconyLocation, spellIndex:int)
signal placedApplierGroup(info:Array[Variant]) # isPlaced:bool, loc:GlobalEnums.BalconyLocation, spellIndex:int

# ending signals
signal endTurnSignal
signal endGameSignal(isWin:bool)

# audience signals
signal changeAudience(num:int)
signal recoverHoard
signal activateBonusMulti(bonusMultiplier:int)

# meta signals
signal closeGame
signal quitToMainMenu
signal openOptions
