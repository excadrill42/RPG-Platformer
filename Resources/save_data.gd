extends Resource
class_name SaveData
@export var jump_unlocked = false
@export var sprint_unlocked = false
@export var player_position: Vector2 = Vector2(309.0, 227.0)
@export var player_level: int = 1
@export var player_xp: int = 0
@export var xp_curve: Curve
@export var max_level = 20
@export var current_xp: float = 0.0
@export var quests_completed: Dictionary = {
	1: false,
	2: false,
	3: false,
	4: false,
	5: false,
	6: false
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func unlock_all():
	for prop in get_property_list():
		if prop["type"] == TYPE_BOOL:
			set(prop["name"],  true)

func get_required_xp(level: int) -> int:
	return int(xp_curve.sample(level))

func update_level():
	var levels_gained = 0
	while player_level < max_level and player_xp >= get_required_xp(player_level + 1):
		print(player_xp)
		player_level += 1
		levels_gained += 1
		print("Level up! Now level: ", player_level)
		global.unlock(player_level)
	var new_current_xp = get_new_current_xp()
	global.update_xp_bar.emit(current_xp, levels_gained, new_current_xp)
	current_xp = new_current_xp

func get_new_current_xp() -> float:
	var xp_over_previous_level: float = player_xp - get_required_xp(player_level)
	print("player_xp: " + str(player_xp))
	print("xp over previous level: " + str(xp_over_previous_level))
	var xp_for_next_level: float = get_required_xp(player_level + 1) - get_required_xp(player_level)
	print("xp for next level: " + str(xp_for_next_level))
	var xp = (xp_over_previous_level / xp_for_next_level) * 100.0
	print("xp: " + str(xp))
	return xp
