extends Control
class_name UI_ApplierSpawners

@onready var topPanel:Anim_SlideFromEdge = %TopPanel
@onready var midPanel:Anim_SlideFromEdge = %MidPanel
@onready var botPanel:Anim_SlideFromEdge = %BotPanel

@onready var panelShowing:Array[bool] = [false, false, false]

@onready var topButtons:Array[ApplierSpawnButton] = [%TopBut1, %TopBut2, %TopBut3]
@onready var midButtons:Array[ApplierSpawnButton] = [%MidBut1, %MidBut2, %MidBut3]
@onready var botButtons:Array[ApplierSpawnButton] = [%BotBut1, %BotBut2, %BotBut3]

signal applierSpawnButtonPressed(loc:GlobalEnums.BalconyLocation, spellIndex:int)

func _ready() -> void:
	topButtons[0].button_down.connect(_on_top1_button_pressed)
	topButtons[1].button_down.connect(_on_top2_button_pressed)
	topButtons[2].button_down.connect(_on_top3_button_pressed)
	midButtons[0].button_down.connect(_on_mid1_button_pressed)
	midButtons[1].button_down.connect(_on_mid2_button_pressed)
	midButtons[2].button_down.connect(_on_mid3_button_pressed)
	botButtons[0].button_down.connect(_on_bot1_button_pressed)
	botButtons[1].button_down.connect(_on_bot2_button_pressed)
	botButtons[2].button_down.connect(_on_bot3_button_pressed)

# spell Array: [spellName:String, waveAvailable:int, applierArea:Array[Vector2i], multiplier:int]
func set_buttons(loc:GlobalEnums.BalconyLocation, color:Color, spellList:Array[Array], bonusMultiplier:int) -> void:
	var buttonList:Array[ApplierSpawnButton]
	var panel:Anim_SlideFromEdge
	match loc:
		GlobalEnums.BalconyLocation.TOP:
			buttonList = topButtons
			panel = topPanel
		GlobalEnums.BalconyLocation.MID:
			buttonList = midButtons
			panel = midPanel
		GlobalEnums.BalconyLocation.BOT:
			buttonList = botButtons
			panel = botPanel
	
	var hasButtons:bool = false
	
	for i in range(3):
		if i < spellList.size():
			var applierArea:Array[Vector2i]
			applierArea.assign(spellList[i][2])
			buttonList[i].setup_button(applierArea, color, spellList[i][3], spellList[i][0], bonusMultiplier)
			buttonList[i].show()
			buttonList[i].queue_redraw()
			
			hasButtons = true
		else:
			buttonList[i].hide()
	
	if panelShowing[loc] == false and hasButtons:
		panelShowing[loc] = true
		panel.slide_in()
	elif panelShowing[loc] == true and not hasButtons:
		panelShowing[loc] = false
		panel.slide_out()
	

func disable_button(loc:GlobalEnums.BalconyLocation, spellIndex:int) -> void:
	match loc:
		GlobalEnums.BalconyLocation.TOP:
			topButtons[spellIndex].disabled = true
		GlobalEnums.BalconyLocation.MID:
			midButtons[spellIndex].disabled = true
		GlobalEnums.BalconyLocation.BOT:
			botButtons[spellIndex].disabled = true

func enable_button(loc:GlobalEnums.BalconyLocation, spellIndex:int) -> void:
	match loc:
		GlobalEnums.BalconyLocation.TOP:
			topButtons[spellIndex].disabled = false
		GlobalEnums.BalconyLocation.MID:
			midButtons[spellIndex].disabled = false
		GlobalEnums.BalconyLocation.BOT:
			botButtons[spellIndex].disabled = false

func enable_all_buttons() -> void:
	for button:Button in topButtons:
		if button.visible == true:
			button.disabled = false
	for button:Button in midButtons:
		if button.visible == true:
			button.disabled = false
	for button:Button in botButtons:
		if button.visible == true:
			button.disabled = false

# signals
func _on_top1_button_pressed():
	applierSpawnButtonPressed.emit(GlobalEnums.BalconyLocation.TOP, 0)

func _on_top2_button_pressed():
	applierSpawnButtonPressed.emit(GlobalEnums.BalconyLocation.TOP, 1)

func _on_top3_button_pressed():
	applierSpawnButtonPressed.emit(GlobalEnums.BalconyLocation.TOP, 2)

func _on_mid1_button_pressed():
	applierSpawnButtonPressed.emit(GlobalEnums.BalconyLocation.MID, 0)

func _on_mid2_button_pressed():
	applierSpawnButtonPressed.emit(GlobalEnums.BalconyLocation.MID, 1)

func _on_mid3_button_pressed():
	applierSpawnButtonPressed.emit(GlobalEnums.BalconyLocation.MID, 2)

func _on_bot1_button_pressed():
	applierSpawnButtonPressed.emit(GlobalEnums.BalconyLocation.BOT, 0)

func _on_bot2_button_pressed():
	applierSpawnButtonPressed.emit(GlobalEnums.BalconyLocation.BOT, 1)

func _on_bot3_button_pressed():
	applierSpawnButtonPressed.emit(GlobalEnums.BalconyLocation.BOT, 2)
