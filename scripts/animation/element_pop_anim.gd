extends Sprite2D
class_name Anim_ElementPopAnim

@export var tweenDuration:float = 0.4
@export var animationDelay:float = 0.3

var elementSpriteLoader:ElementSpriteLoader = ElementSpriteLoader.new()

var elementName:String

signal popping

func init_anim(elementN:String) -> void:
	elementName = elementN
	texture = elementSpriteLoader.get_element_sprite(elementName)
	
	await animate()

func animate() -> void:
	position.y = 50
	# animate element popping up and fading away
	var tween:Tween = create_tween()
	tween.tween_property(self, "position:y", 0.0, tweenDuration)\
		.from(50)\
		.set_trans(Tween.TRANS_QUAD)\
		.set_ease(Tween.EASE_IN)
	tween.tween_property(self, "modulate:a", 0.0, tweenDuration)\
		.from(1.0)\
		.set_trans(Tween.TRANS_QUAD)\
		.set_ease(Tween.EASE_IN)
	
	# audio
	popping.emit()
	
	# free once finished
	tween.tween_callback(queue_free)
	await get_tree().create_timer(animationDelay).timeout
