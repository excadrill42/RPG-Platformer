extends Node2D

@onready var Player = $Player

var reloaded : bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reloaded = global.world_reloaded
	if reloaded:
		Player.position = global.player_current_position
		global.world_reloaded = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
