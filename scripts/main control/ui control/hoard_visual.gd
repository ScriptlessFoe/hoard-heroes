extends Control
class_name UI_HoardVisual

@onready var texture:Anim_SlideFromEdge = %TextureRect
@onready var mangoes:TextureRect = %TextureRectMangos

func _ready() -> void:
	hide()
	mangoes.hide()

func activate_mangoes() -> void:
	mangoes.show()

func open_panel() -> void:
	show()
	texture.slide_in()
	await texture.tween.finished
	await get_tree().create_timer(0.7).timeout

func close_panel() -> void:
	texture.slide_out()
	texture.tween.tween_callback(func(): hide())
	await texture.tween.finished
