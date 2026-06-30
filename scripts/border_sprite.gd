extends CollisionShape2D
class_name BorderSprite

var elementSpriteLoader:ElementSpriteLoader = ElementSpriteLoader.new()

@onready var sprite2D:Sprite2D = %Sprite2D

func init_border_sprite(elementName:String) -> void:
	var borderSprite:Texture2D = elementSpriteLoader.get_border_sprite(elementName)
	sprite2D.texture = borderSprite
	sprite2D.scale = Vector2(0.4, 0.4)
