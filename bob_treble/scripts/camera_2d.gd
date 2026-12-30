extends Camera2D

@onready var character: CharacterBody2D = $"../Character"
@export var smooth_speed := 9.0

var fixY := 0.0

func _ready() -> void:
	fixY = global_position.y
	
func _physics_process(delta: float) -> void:
	if not character:
		return
	global_position.x = lerp(global_position.x, character.global_position.x, smooth_speed * delta)
	global_position.y = fixY
