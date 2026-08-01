extends Control
class_name Anim_SlideFromEdge

enum FromDirection {
	TOP,
	BOTTOM,
	LEFT,
	RIGHT
}

@export var slideDuration:float = 0.4
@export var slideDirection:FromDirection = FromDirection.TOP
@export var slideInOnReady:bool = false

var tween:Tween
var outPos:float
var originalPos:float
var property:String

signal sliding

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_positions()
	call_deferred("reset_to_hidden_state")
	
	if slideInOnReady:
		slide_in()

func setup_positions() -> void:
	match slideDirection:
		FromDirection.TOP:
			originalPos = global_position.y
			outPos = -size.y
			property = "global_position:y"
		FromDirection.BOTTOM:
			originalPos = global_position.y
			outPos = get_viewport_rect().size.y
			property = "global_position:y"
		FromDirection.LEFT:
			originalPos = global_position.x
			outPos = -size.x
			property = "global_position:x"
		FromDirection.RIGHT:
			originalPos = global_position.x
			outPos = get_viewport_rect().size.x
			property = "global_position:x"

func reset_to_hidden_state() -> void:
	match slideDirection:
		FromDirection.TOP, FromDirection.BOTTOM:
			position.y = outPos
		FromDirection.LEFT, FromDirection.RIGHT:
			position.x = outPos
	

func slide_in() -> void:
	if tween and tween.is_running():
		tween.kill()
	
	tween = create_tween()
	tween.tween_property(self, property, originalPos, slideDuration)\
		.from(outPos)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_OUT)
	
	sliding.emit()

func slide_out() -> void:
	if tween and tween.is_running():
		tween.kill()
	
	tween = create_tween()
	tween.tween_property(self, property, outPos, slideDuration)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_IN)
	
	sliding.emit()
