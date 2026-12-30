extends StaticBody2D

@onready var audio_player: AudioStreamPlayer2D = $soundP
@export var note_sound: AudioStream

var squash_tween: Tween
var base_scale: Vector2
var note_index: int = -1
var spawner: Node2D = null


func _ready() -> void:
	base_scale = scale
	if note_sound:
		audio_player.stream = note_sound

func on_hit() -> void:
	if spawner:
		spawner.note_hit(note_index)
	
	if audio_player.stream:
		audio_player.play()
	if squash_tween:
		squash_tween.kill()
	
	# squach and stretchs
	squash_tween = create_tween()
	squash_tween.tween_property(self, "scale", base_scale * Vector2(1.35, 0.65), 0.06).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	squash_tween.tween_property(self, "scale", base_scale * Vector2(0.85, 1.2), 0.08).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	squash_tween.tween_property(self, "scale", base_scale, 0.12).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
