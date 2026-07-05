extends Control
class_name BalconyVisualController

@export var characterTextures:Array[Texture] = []

@onready var topSprite:TextureRect = %TopCharacterSpr
@onready var midSprite:TextureRect = %MidCharacterSpr
@onready var botSprite:TextureRect = %BotCharacterSpr

enum Balcony {
	TOP,
	MID,
	BOT
}

func set_balcony_character(location:Balcony, character:GlobalEnums.BalconyCharacters) -> void:
	match location:
		Balcony.TOP:
			topSprite.texture = characterTextures[character]
		Balcony.MID:
			midSprite.texture = characterTextures[character]
		Balcony.BOT:
			botSprite.texture = characterTextures[character]

func clear_balcony_character(location:Balcony) -> void:
	match location:
		Balcony.TOP:
			topSprite.texture = null
		Balcony.MID:
			midSprite.texture = null
		Balcony.BOT:
			botSprite.texture = null
