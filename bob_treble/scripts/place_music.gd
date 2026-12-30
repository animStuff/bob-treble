extends Node2D
@onready var staff: Node2D = $"../staff"
var last_note: Node2D = null
var currentIndx := 0

var staff_notes := ["D4", "E4", "F4", "G4", "A4", "B4", "C5", "D5", "E5", "F5", "G5"]
const sounds := {
	"D4_s": preload("res://assets/music/wav_out/D4.wav"),
	"E4_s": preload("res://assets/music/wav_out/E4.wav"),
	"F4_s": preload("res://assets/music/wav_out/F4.wav"),
	"G4_s": preload("res://assets/music/wav_out/G4.wav"),
	"A4_s": preload("res://assets/music/wav_out/A4.wav"),
	"B4_s": preload("res://assets/music/wav_out/B4.wav"),
	"C5_s": preload("res://assets/music/wav_out/C5.wav"),
	"D5_s": preload("res://assets/music/wav_out/D5.wav"),
	"E5_s": preload("res://assets/music/wav_out/E5.wav"),
	"F5_s": preload("res://assets/music/wav_out/F5.wav"),
	"G5_s": preload("res://assets/music/wav_out/G5.wav"	)
}

var music_notes := [
	"B4", "B4", "C5", "D5", "D5", "C5", "B4", "A4",
	"G4", "G4", "A4", "B4", "B4", "A4", "A4",
	"B4", "B4", "C5", "D5", "D5", "C5", "B4", "A4",
	"G4", "G4", "A4", "B4", "A4", "G4", "G4"
]

const quarterNote := preload("res://scenes/quarter_note.tscn")
@export var X_spacing := 38
@export var Y_spacing := 9.5



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var count := 0

	for note in music_notes:
		var index := staff_notes.find(note)
		var Ypos := 40 - Y_spacing*(index -1)
		var Xpos := -50 + count*X_spacing
		var posVect := Vector2(Xpos, Ypos)
		last_note = spawn_note("%s_s" % note, posVect, count)
		count += 1
	
	if staff:
		staff.set_all_end_x(last_note.global_position.x + 50)
		
func spawn_note(note_name: String, pos: Vector2, idx: int) -> Node2D:
	var note := quarterNote.instantiate()
	note.position = pos
	note.note_index = idx
	note.spawner = self
	note.get_node("soundP").stream = sounds[note_name]
	add_child(note)
	return note
	

func note_hit(idx: int) -> void:
	if idx == currentIndx:
		currentIndx += 1
		print("crct-> Next index: ", currentIndx)

		if currentIndx >= music_notes.size():
			await get_tree().create_timer(0.5).timeout
			get_tree().change_scene_to_file("res://scenes/win_screen.tscn")
	else:
		print("wrong!", currentIndx, " got ", idx)
		await get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_file("res://scenes/again.tscn")
