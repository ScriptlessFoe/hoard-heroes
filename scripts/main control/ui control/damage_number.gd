extends Label
class_name UI_DamageNumber

func init_label(value:int) -> void:
	text = str(value)
	await animate_label()
	queue_free()

func animate_label() -> void:
	position = Vector2(randf_range(-40, 40), randf_range(10, 50))
	
	var tween:Tween = create_tween().set_parallel(true)
	tween.tween_property(self, "position:y", position.y - 25, 0.25)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position:y", position.y, 0.25)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_IN)\
		.set_delay(0.25)
	tween.tween_property(self, "scale", Vector2.ZERO, 0.25)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_IN)\
		.set_delay(0.5)
	
	await tween.finished
