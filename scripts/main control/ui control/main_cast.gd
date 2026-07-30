extends MarginContainer

@onready var balconySprite:TextureRect = %"Balcony Sprite"
@onready var portraitSprite:TextureRect = %"Portrait Sprite"
@onready var nameLabel:Label = %Name
@onready var elementLabel:Label = %Element

@onready var prevButton:Button = %Prev
@onready var nextButton:Button = %Next

var charNameDict:CharacterNameDict = CharacterNameDict.new()
var charSpriteLoader:CharacterSpriteLoader = CharacterSpriteLoader.new()

var characters:Array[Character] = [
	CharacterFireAero.new(),
	CharacterWaterShrimp.new(),
	CharacterColdPenguin.new(),
	CharacterEarthFlicker.new(),
	CharacterLightningKrios.new(),
	CharacterAirStream.new()
]
var numChars:int:
	get:
		return characters.size()

var index:int = 0

func _ready() -> void:
	prevButton.pressed.connect(_on_prevButton_pressed)
	nextButton.pressed.connect(_on_nextButton_pressed)
	
	set_character(characters[index])

func set_character(character:Character) -> void:
	var charEnum:GlobalEnums.BalconyCharacters = character.characterEnum
	balconySprite.texture = charSpriteLoader.get_character_sprite(charEnum, CharacterSpriteLoader.SpriteType.BALCONY_DEFAULT)
	portraitSprite.texture = charSpriteLoader.get_character_sprite(charEnum, CharacterSpriteLoader.SpriteType.PORTRAIT_DEFAULT)
	nameLabel.text = charNameDict.get_character_name(charEnum)
	elementLabel.text = character.element.capitalize()
	elementLabel.add_theme_color_override("font_color", character.color)

func _on_prevButton_pressed() -> void:
	index -= 1
	index = index%numChars
	set_character(characters[index])

func _on_nextButton_pressed() -> void:
	index += 1
	index = index%numChars
	set_character(characters[index])
