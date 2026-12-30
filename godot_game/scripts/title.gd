extends Control

const game:= preload("uid://cb1jk8rvrqtdt")
var squash_tween: Tween

func _ready() -> void:
	var pbtn := $HBoxContainer/PLAY
	var qbtn := $HBoxContainer/QUIT

	# Connect hover signals for both buttons
	for btn in [pbtn, qbtn]:
		btn.mouse_entered.connect(_animate_btn.bind(btn, Vector2(1.12, 1.12)))
		btn.mouse_exited.connect(_animate_btn.bind(btn, Vector2.ONE))
		btn.button_down.connect(_animate_btn.bind(btn, Vector2(0.92, 0.92)))
		btn.button_up.connect(_animate_btn.bind(btn, Vector2(1.12, 1.12)))

	pbtn.pressed.connect(_on_play_button_pressed)
	qbtn.pressed.connect(_on_quit_button_pressed)

func _animate_btn(target: Control, target_scale: Vector2) -> void:
	target.pivot_offset = target.size / 2.0
	var tween := create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(target, "scale", target_scale, 0.12)

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(game)
	

func _on_quit_button_pressed() -> void:

	get_tree().quit()

func squach_stretch(target: Control) -> void:
	if squash_tween:
		squash_tween.kill()
	
		
	target.pivot_offset = target.size / 2.0
	var base := Vector2.ONE
		
	squash_tween = create_tween()
	squash_tween.tween_property(target, "scale", base * Vector2(1.35, 0.65), 0.06).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	squash_tween.tween_property(target, "scale", base * Vector2(0.85, 1.2), 0.08).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	squash_tween.tween_property(target, "scale", base, 0.12).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
