extends Node

var dev_mode = false

var save_location = "res://Resources/save.tres"
var save_data: SaveData = load(save_location)
var previous_xp: int = 0
var Player: CharacterBody2D

# Signals
signal toggle_movement
signal toggle_level_menu
signal input_pressed
signal player_ready
signal update_xp_bar(start, levels, end)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if dev_mode:
		save_data.unlock_all()
		save_progress()

func unlock(level):
	match level:
		2:
			save_data.jump_unlocked = true
		3:
			save_data.sprint_unlocked = true

func save_progress():
	ResourceSaver.save(save_data, save_location)

func gain_experience(quest_num):
	await player_ready
	if save_data.player_xp > previous_xp:
		print("gaining experience")
		toggle_movement.emit.call_deferred()
		toggle_level_menu.emit.call_deferred()
		save_data.update_level()
		await input_pressed
		toggle_movement.emit.call_deferred()
		toggle_level_menu.emit.call_deferred()
	save_data.quests_completed[quest_num] = true
	#save_progress()

func connect_player_signals(player: CharacterBody2D):
	player_ready.emit()
	player.input_pressed.connect(_on_input_pressed)

func _on_input_pressed():
	input_pressed.emit()
