extends Resource
class_name SaveData
@export var jump_unlocked = false
@export var sprint_unlocked = false
@export var player_position: Vector2 = Vector2(309.0, 227.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func unlock_all():
	for prop in get_property_list():
		if prop["type"] == TYPE_BOOL:
			set(prop["name"],  true)
