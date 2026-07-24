extends Resource
class_name GlobalEnums

enum Target {
	PARENT, ## generic parent, can be either enemy or tile
	ENEMY, ## enemy target only, useful for when a tile targets an enemy (like damaging attacks). include a "location" : Vector2Di tag
	TILE, ## tile target only, useful for when an enemy affects a tile (environmental effects) include a "location" : Vector2Di tag
	AREA ## affects both enemies and tiles in a defined area, include a "location" : Vector2Di tag and use "area" : Array[Vector2Di] tag with relative positions
}

enum Type {
	DAMAGE, ## "value" : int to define damage (maybe eventually damage types for weakness thingies?)
	MOVE, ## "value" : Vector2Di to define movement. only applies to enemies. "occupation" : Dict to provide current board occupation
	SLOW, ## "value" : int to define steps to add. "frozen" : bool to indicate if frozen. only applies to enemies.
	ELEMENT ## "value" : int to define how many elements to add. "element" : String to specify type of element
}
## other tags. "delayed" : null, optional tag places action into a queue to be performed last

enum Occupation { ## used for playfield occupation.
	EMPTY, 
	ENEMY,
	OBJECT
}

enum ElementSource { ## used to define how elements behave depending on what it is attached to
	ENEMY,
	TILE
}

enum BalconyCharacters { ## used to identify different main characters
	FIRE_AERO,
	EARTH_FLICKER,
	LIGHTNING_KRIOS,
	COLD_PENGUIN,
	WATER_SHRIMP,
	AIR_STREAM
}

enum BalconyLocation { ## defines the 3 balcony spaces
	TOP,
	MID,
	BOT
}

enum EnemyType { ## used to identify different enemy types
	NORMAL,
	TOUGH,
	FAST,
	RANDOM
}

enum Timelines { ## enum of all timelines used for cutscenes
	REHEARSAL_1_A,
	REHEARSAL_2_A,
	REHEARSAL_3_A
}
