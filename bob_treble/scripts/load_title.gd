extends Control # or Node2D, whatever the root is

func _ready() -> void:
	await get_tree().create_timer(0.6).timeout
	get_tree().change_scene_to_file("res://scenes/title.tscn")
