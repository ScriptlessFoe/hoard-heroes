extends Control
class_name UI_Options

@onready var masterVolSlider:HSlider = %MasterVolumeSlider
@onready var musicVolSlider:HSlider = %MusicVolumeSlider
@onready var sfxVolSlider:HSlider = %SFXVolumeSlider
@onready var closeButton:Button = %Close

var masterBus:int = AudioServer.get_bus_index("Master")
var musicBus:int = AudioServer.get_bus_index("Music")
var sfxBus:int = AudioServer.get_bus_index("SFX")

func _ready() -> void:
	set_up_audio_slider(masterBus, masterVolSlider, _on_masterVolSlider_value_changed)
	set_up_audio_slider(musicBus, musicVolSlider, _on_musicVolSlider_value_changed)
	set_up_audio_slider(sfxBus, sfxVolSlider, _on_sfxVolSlider_value_changed)
	
	sfxVolSlider.drag_ended.connect(func(_i:int): GlobalAudioPlayer.popSound.emit())
	
	closeButton.pressed.connect(_on_closeButton_pressed)

func set_up_audio_slider(bus:int, slider:HSlider, signalFunc:Callable) -> void:
	slider.value = db_to_linear(AudioServer.get_bus_volume_db(bus))
	slider.value_changed.connect(signalFunc)

func _on_masterVolSlider_value_changed(new_value:float) -> void:
	AudioServer.set_bus_volume_db(masterBus, linear_to_db(new_value))

func _on_musicVolSlider_value_changed(new_value:float) -> void:
	AudioServer.set_bus_volume_db(musicBus, linear_to_db(new_value))

func _on_sfxVolSlider_value_changed(new_value:float) -> void:
	AudioServer.set_bus_volume_db(sfxBus, linear_to_db(new_value))

func _on_closeButton_pressed() -> void:
	queue_free()
