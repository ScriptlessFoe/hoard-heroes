extends Button
class_name ApplierSpawnButton

# parameters for the dots
@export var dot_area:Array[Vector2i] = []
@export var dot_radius:float = 3.0
@export var dot_color:Color = Color.WHITE
@export var dot_spacing:float = 10.0
@export var pattern_offset:Vector2 = Vector2(50, 50)

@onready var spellNameLabel:Label = %"Spell Name"
@onready var multiplierLabel:Label = %Multi

func setup_button(area:Array[Vector2i], color:Color, multiplier:int, spellName:String, bonusMultiplier:int = 1) -> void:
	dot_area = area
	dot_color = color
	
	multiplierLabel.text = "x" + str(multiplier*bonusMultiplier)
	if bonusMultiplier > 1:
		multiplierLabel.add_theme_color_override("font_color", Color.GREEN)
	else:
		multiplierLabel.add_theme_color_override("font_color", Color.WHITE)
	
	spellNameLabel.text = spellName

func _draw() -> void:
	for loc:Vector2i in dot_area:
		var pos:Vector2 = Vector2(loc.x*dot_spacing, loc.y*dot_spacing) + pattern_offset
		draw_circle(pos, dot_radius, dot_color)
