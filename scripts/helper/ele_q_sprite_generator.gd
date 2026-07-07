extends Marker2D
class_name ElementSpriteGen

@export var queueWidth:float = 75
@export var elementsPerLine:int = 4
var spacingSize:float:
	get:
		return queueWidth / (elementsPerLine - 1)
@export var iconScale:float = 0.1

var elementSpriteLoader:ElementSpriteLoader = ElementSpriteLoader.new()

func show_short_queue(elementQueue:Array[Element]) -> void:
	delete_children()
	var length:int = elementQueue.size()
	if length > elementsPerLine:
		length = elementsPerLine
	for i in range(length):
		var new_sprite:Sprite2D = Sprite2D.new()
		add_child(new_sprite)
		new_sprite.texture = elementSpriteLoader.get_element_sprite(elementQueue[i].elementName)
		new_sprite.scale = Vector2(iconScale, iconScale)
		new_sprite.position = Vector2((i*spacingSize) - (queueWidth/2), 0)
		new_sprite.self_modulate.a = 0.5

func show_long_queue(elementQueue:Array[Element]) -> void:
	delete_children()
	var length:int = elementQueue.size()
	for i in range(length):
		var new_sprite:Sprite2D = Sprite2D.new()
		add_child(new_sprite)
		new_sprite.texture = elementSpriteLoader.get_element_sprite(elementQueue[i].elementName)
		new_sprite.scale = Vector2(iconScale, iconScale)
		new_sprite.position = Vector2(((i%elementsPerLine)*spacingSize) - (queueWidth/2), -i/elementsPerLine*spacingSize)

func hide_queue() -> void:
	delete_children()

func delete_children() -> void:
	for n in get_children():
		remove_child(n)
		n.queue_free()

func _on_element_queue_changed(elementQueue:Array[Element], displayFull:bool) -> void:
	if displayFull:
		show_long_queue(elementQueue)
	else:
		show_short_queue(elementQueue)
