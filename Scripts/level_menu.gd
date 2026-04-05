extends Control
@onready var xp_bar: ProgressBar = $MarginContainer/VBoxContainer/XpBar
@onready var level_label: Label = $MarginContainer/VBoxContainer/LevelLabel
@onready var level_up_label: Label = $MarginContainer/VBoxContainer/LevelUpLabel

var unlocks = {
	2: "jump",
	3: "sprint",
}

var level: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global.toggle_level_menu.connect(toggle_visibility)
	global.update_xp_bar.connect(update_bar)

func toggle_visibility():
	visible = !visible

func update_bar(start_value: float, levels_gained: int, end_value: float):
	level = global.save_data.player_level - levels_gained
	update_level_label()
	var tween = create_tween()
	xp_bar.value = start_value
	for i in levels_gained:
		print("hello")
		tween.tween_property(xp_bar, "value", 100.0, 1.0)
		tween.tween_property(xp_bar, "value", 0.0, 0.0)
		tween.tween_callback(func ():
			level += 1
			update_level_label()
			update_level_up_label()
		)
	tween.tween_property(xp_bar, "value", end_value, 1.0)

func update_level_label():
	level_label.text = "Level: %s" % level

func update_level_up_label():
	level_up_label.text = "Congrats! You are now level %s. You unlocked %s!" % [level, unlocks[level]]
