extends Control
class_name UI_AudienceCounter

@onready var label:Label = %Label

func update_audience_label(audienceCount:int):
	label.text = "Audience X " + str(audienceCount)
