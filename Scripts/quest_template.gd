extends Node2D

@onready var LevelEnd: Area2D = $LevelEnd
@onready var Player: CharacterBody2D = $QuestPlayer
@onready var QuestMenu: Control = $UI/QuestMenu

@export var WorldOrigin : String
@export var Unlockable: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for node in get_tree().get_nodes_in_group("death"):
		node.reset.connect(reset)
	LevelEnd.body_entered.connect(exit_level)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		pause_game()

func reset():
	get_tree().reload_current_scene()

func exit_level(body):
	if body.is_in_group("player"):
		global.unlock(Unlockable)
		call_deferred("change_scene")

func change_scene():
	var world = WorldOrigin
	if ResourceLoader.exists(world):
		var world_scene = load(world)
		if world_scene is PackedScene:
			global.world_reloaded = true
			get_tree().change_scene_to_packed(world_scene)

func pause_game():
	Player.movement_stopped = true
	QuestMenu.show()

func _on_resume_pressed() -> void:
	Player.movement_stopped = false
	QuestMenu.hide()


func _on_exit_level_pressed() -> void:
	call_deferred("change_scene")
