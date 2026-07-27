extends Control
class_name UI_EnemyQueuePanel

@export var enemyTextures:Array[Texture]

@onready var panel:Anim_SlideFromEdge = %PanelContainer
@onready var textureRect:TextureRect = %TextureRect

func _ready() -> void:
	hide()

func set_enemy_texture(enemyType:GlobalEnums.EnemyType) -> void:
	textureRect.texture = enemyTextures[enemyType]

func open_panel() -> void:
	set_process_unhandled_input(true)
	show()
	panel.slide_in()
	await panel.tween.finished

func close_panel() -> void:
	panel.slide_out()
	panel.tween.tween_callback(func(): queue_free())
	await panel.tween.finished

func unblock_input() -> void:
	set_process_unhandled_input(false)
