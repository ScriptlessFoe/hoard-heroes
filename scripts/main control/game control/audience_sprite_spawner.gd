extends Node
class_name AudienceSpriteSpawner

@export var audienceSpriteTextures:Array[Texture2D]
@export var slideDuration = 0.4

var currentAudienceSprites:Array[Sprite2D]
var unusedTextures:Array[Texture2D]

func _ready() -> void:
	unusedTextures.assign(audienceSpriteTextures)

func add_audience_member() -> void:
	if unusedTextures.size() == 0:
		unusedTextures.assign(audienceSpriteTextures)
	
	var texture:Texture2D = unusedTextures.pick_random()
	unusedTextures.erase(texture)
	
	var newSprite:Sprite2D = Sprite2D.new()
	add_child(newSprite)
	currentAudienceSprites.append(newSprite)
	newSprite.texture = texture
	newSprite.z_index = 51
	animate_sprite_enter(newSprite)

func remove_audience_member() -> void:
	if currentAudienceSprites.is_empty():
		return
	var audienceMember:Sprite2D = currentAudienceSprites.pick_random()
	currentAudienceSprites.erase(audienceMember)
	
	animate_sprite_exit(audienceMember)

func animate_sprite_enter(sprite:Sprite2D):
	var faceDirection:int = [-1,1].pick_random()
	var xPos:float = 960 + randf_range(100, 740)*faceDirection
	if faceDirection == -1:
		sprite.flip_h = true
	
	var startPos:Vector2 = Vector2(xPos, 1080)
	var finalYPos:float = randf_range(950,1050)
	
	sprite.position = startPos
	var tween = create_tween()
	tween.tween_property(sprite, "global_position:y", finalYPos, slideDuration)\
		.from(startPos.y)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_OUT)
	
	GlobalAudioPlayer.clapSound.emit()

func animate_sprite_exit(sprite:Sprite2D):
	var yPos:float = sprite.position.y
	var finalYPos:float = 1080+150
	
	var tween = create_tween()
	tween.tween_property(sprite, "global_position:y", finalYPos, slideDuration)\
		.from(yPos)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_OUT)
	
	await tween.finished
	sprite.queue_free()
