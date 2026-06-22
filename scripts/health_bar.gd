extends ProgressBar
class_name HealthBar

@onready var label = %Label

func init_health_bar(maxHealth:int) -> void:
	max_value = maxHealth
	update_health_bar(maxHealth, maxHealth)

func update_health_bar(health:int, maxHealth:int) -> void:
	value = health
	label.text = str(health) + " / " + str(maxHealth)
