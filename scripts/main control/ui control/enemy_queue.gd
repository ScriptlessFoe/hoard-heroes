extends Control
class_name UI_EnemyQueue

@export var enemyQueuePanel:PackedScene

@onready var hbox:HBoxContainer = %HBoxContainer

func add_panel(enemyType:GlobalEnums.EnemyType) -> void:
	var newPanel:UI_EnemyQueuePanel = enemyQueuePanel.instantiate()
	hbox.add_child(newPanel)
	hbox.move_child(newPanel, 0)
	newPanel.set_enemy_texture(enemyType)
	await newPanel.open_panel()

func pop_panel() -> void:
	if hbox.get_child_count() == 0:
		return
	var panel:UI_EnemyQueuePanel = hbox.get_child(hbox.get_child_count() - 1)
	await panel.close_panel() # this frees the panel

func clear_queue() -> void:
	var children:Array[Node] = hbox.get_children()
	for child:Node in children:
		if child is UI_EnemyQueuePanel:
			await child.close_panel()
