extends StaticBody2D

var player_in_range = false
var player
@export var npc_name : String
@export var dialogue = ["Hello"]
@export var quest_screen : String
@export var quest : String

func _on_talk_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true
		player = body

func _on_talk_area_body_exited(body: Node2D) -> void:
	player_in_range = false

func _process(delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("e"):
		if !player.talking:
			player.talk(dialogue, npc_name, quest_screen, quest)
