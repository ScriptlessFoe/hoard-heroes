extends Node
# GlobalAudioPlayer
# plays audio effects for certain repeatable things without having to change nodes directly

const BUTTON_SOUND:AudioStreamWAV = preload("res://audio/sfx/button click.wav")
const SLIDE_SOUND:AudioStreamWAV = preload("res://audio/sfx/swoosh.wav")
const POP_SOUND:AudioStreamWAV = preload("res://audio/sfx/pop.wav")
const SPLAT_SOUND:AudioStreamMP3 = preload("res://audio/sfx/ralsei-splat.mp3")
const CLICK_IN_SOUND:AudioStreamWAV = preload("res://audio/sfx/click-in.wav")
const CLICK_OUT_SOUND:AudioStreamWAV = preload("res://audio/sfx/click-out.wav")
const CLAP_SOUND:AudioStreamWAV = preload("res://audio/sfx/clap.wav")
const FALL_SOUND:AudioStreamWAV = preload("res://audio/sfx/falling.wav")
const CROWD_SAD_SOUND:AudioStreamMP3 = preload("res://audio/sfx/crowd sad wii.mp3")
const CROWD_CHEER_SOUND:AudioStreamWAV = preload("res://audio/sfx/crowd cheer.wav")

var buttonAudioPlayer:AudioStreamPlayer
var slideAudioPlayer:AudioStreamPlayer
var elementPopAudioPlayer:AudioStreamPlayer
var applierGroupGrabAudioPlayer:AudioStreamPlayer
var applierGroupReleaseAudioPlayer:AudioStreamPlayer
var enemyFallingAudioPlayer:AudioStreamPlayer

signal splatSound
signal clapSound
signal popSound
signal crowdSadSound
signal crowdCheerSound

func _ready() -> void:
	buttonAudioPlayer = setup_audio_stream_player(buttonAudioPlayer, BUTTON_SOUND, &"SFX", 8)
	slideAudioPlayer = setup_audio_stream_player(slideAudioPlayer, SLIDE_SOUND, &"SFX", 1)
	elementPopAudioPlayer = setup_audio_stream_player(elementPopAudioPlayer, POP_SOUND, &"SFX", 3)
	applierGroupGrabAudioPlayer = setup_audio_stream_player(applierGroupGrabAudioPlayer, CLICK_IN_SOUND, &"SFX", 1)
	applierGroupReleaseAudioPlayer = setup_audio_stream_player(applierGroupReleaseAudioPlayer, CLICK_OUT_SOUND, &"SFX", 1)
	enemyFallingAudioPlayer = setup_audio_stream_player(enemyFallingAudioPlayer, FALL_SOUND, &"SFX", 4)
	
	splatSound.connect(_play_one_shot_sfx.bind(SPLAT_SOUND))
	clapSound.connect(_play_one_shot_sfx.bind(CLAP_SOUND))
	popSound.connect(elementPopAudioPlayer.play)
	crowdSadSound.connect(_play_one_shot_sfx.bind(CROWD_SAD_SOUND))
	crowdCheerSound.connect(_play_one_shot_sfx.bind(CROWD_CHEER_SOUND))
	
	get_tree().node_added.connect(_on_node_added)

func _on_node_added(node:Node) -> void:
	# intercept nodes when they are added to grab their signals
	if node is BaseButton: # intercept buttons to play button sound effect
		node.pressed.connect(buttonAudioPlayer.play)
	elif node is TabContainer:
		node.tab_changed.connect(func(_i:int): buttonAudioPlayer.play())
	elif node is Anim_SlideFromEdge:
		node.sliding.connect(slideAudioPlayer.play)
	elif node is Anim_ElementPopAnim:
		node.popping.connect(elementPopAudioPlayer.play)
	elif node is ApplierGroup:
		node.grabbed.connect(applierGroupGrabAudioPlayer.play)
		node.released.connect(applierGroupReleaseAudioPlayer.play)
	elif node is EnemyNode:
		node.falling.connect(enemyFallingAudioPlayer.play)

func setup_audio_stream_player(player:AudioStreamPlayer, sound:AudioStream, bus:StringName, polyphony:int) -> AudioStreamPlayer:
	player = AudioStreamPlayer.new()
	player.stream = sound
	player.bus = bus
	player.max_polyphony = polyphony
	add_child(player)
	return player

func _play_one_shot_sfx(sound:AudioStream) -> void:
	var audio:AudioStreamPlayer = AudioStreamPlayer.new()
	audio = AudioStreamPlayer.new()
	audio.stream = sound
	audio.bus = &"SFX"
	add_child(audio)
	audio.play()
	audio.finished.connect(audio.queue_free)
