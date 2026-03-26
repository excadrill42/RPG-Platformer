extends Node

var dev_mode = false

var player_current_position : Vector2
var world_reloaded = false
var save_location = "res://Resources/save.tres"
var save_data: SaveData = load(save_location)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if dev_mode:
		save_data.unlock_all()
		save_progress()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func reload():
	world_reloaded = true

func unlock(move):
	match move:
		"jump":
			save_data.jump_unlocked = true
		"sprint":
			save_data.sprint_unlocked = true
	save_progress()

func save_progress():
	ResourceSaver.save(save_data, save_location)
