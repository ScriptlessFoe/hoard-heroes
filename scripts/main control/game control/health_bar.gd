extends Control
class_name HealthBar

@onready var label = %Label
@onready var progressBar = %ProgressBar

func init_health_bar(maxHealth:int) -> void:
	progressBar.max_value = maxHealth
	update_health_bar(maxHealth, maxHealth)

func update_health_bar(health:int, maxHealth:int) -> void:
	progressBar.value = health
	label.text = str(health) + " / " + str(maxHealth)

func change_font_size(fontSize:int) -> void:
	label.add_theme_font_size_override("font_size", fontSize)
