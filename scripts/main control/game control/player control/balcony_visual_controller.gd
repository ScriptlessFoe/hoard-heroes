extends Control
class_name BalconyVisualController

@onready var topPanel:Anim_SlideFromEdge = %TopBalcony
@onready var midPanel:Anim_SlideFromEdge = %MiddleBalcony
@onready var botPanel:Anim_SlideFromEdge = %BottomBalcony

@onready var topSprite:TextureRect = %TopCharacterSpr
@onready var midSprite:TextureRect = %MidCharacterSpr
@onready var botSprite:TextureRect = %BotCharacterSpr

var characterSpriteLoader:CharacterSpriteLoader = CharacterSpriteLoader.new()

func set_balcony_character(location:GlobalEnums.BalconyLocation, character:GlobalEnums.BalconyCharacters) -> void:
	match location:
		GlobalEnums.BalconyLocation.TOP:
			topSprite.texture = characterSpriteLoader.get_character_sprite(character, characterSpriteLoader.SpriteType.BALCONY_DEFAULT)
			topPanel.slide_in()
		GlobalEnums.BalconyLocation.MID:
			midSprite.texture = characterSpriteLoader.get_character_sprite(character, characterSpriteLoader.SpriteType.BALCONY_DEFAULT)
			midPanel.slide_in()
		GlobalEnums.BalconyLocation.BOT:
			botSprite.texture = characterSpriteLoader.get_character_sprite(character, characterSpriteLoader.SpriteType.BALCONY_DEFAULT)
			botPanel.slide_in()

func clear_balcony_character(location:GlobalEnums.BalconyLocation) -> void:
	match location:
		GlobalEnums.BalconyLocation.TOP:
			topSprite.texture = null
			topPanel.slide_out()
		GlobalEnums.BalconyLocation.MID:
			midSprite.texture = null
			topPanel.slide_out()
		GlobalEnums.BalconyLocation.BOT:
			botSprite.texture = null
			topPanel.slide_out()
