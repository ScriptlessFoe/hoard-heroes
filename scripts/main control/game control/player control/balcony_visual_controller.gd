extends Control
class_name BalconyVisualController

@onready var topSprite:TextureRect = %TopCharacterSpr
@onready var midSprite:TextureRect = %MidCharacterSpr
@onready var botSprite:TextureRect = %BotCharacterSpr

var characterSpriteLoader:CharacterSpriteLoader = CharacterSpriteLoader.new()

func set_balcony_character(location:GlobalEnums.BalconyLocation, character:GlobalEnums.BalconyCharacters) -> void:
	match location:
		GlobalEnums.BalconyLocation.TOP:
			topSprite.texture = characterSpriteLoader.get_character_sprite(character, characterSpriteLoader.SpriteType.BALCONY_DEFAULT)
		GlobalEnums.BalconyLocation.MID:
			midSprite.texture = characterSpriteLoader.get_character_sprite(character, characterSpriteLoader.SpriteType.BALCONY_DEFAULT)
		GlobalEnums.BalconyLocation.BOT:
			botSprite.texture = characterSpriteLoader.get_character_sprite(character, characterSpriteLoader.SpriteType.BALCONY_DEFAULT)

func clear_balcony_character(location:GlobalEnums.BalconyLocation) -> void:
	match location:
		GlobalEnums.BalconyLocation.TOP:
			topSprite.texture = null
		GlobalEnums.BalconyLocation.MID:
			midSprite.texture = null
		GlobalEnums.BalconyLocation.BOT:
			botSprite.texture = null
