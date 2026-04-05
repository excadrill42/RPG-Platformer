extends CharacterBody2D
@onready var textNode: RichTextLabel = $"../UI/DialogueBox/MarginContainer/Panel/Text"
@onready var DialogueBox: Control = $"../UI/DialogueBox"
@onready var npcNameNode: Label = $"../UI/DialogueBox/MarginContainer/Panel/Name"
@onready var HitBox: CollisionShape2D = $HitBox
const SPEED = 150.0

var movement_stopped = false
var talking = false
var direction: Vector2 = Vector2(0.0, 0.0)

signal input_pressed

func _ready() -> void:
	global.connect_player_signals(self)
	global.toggle_movement.connect(toggle_movement)
	position = global.save_data.player_position
	if textNode != null:
		textNode.text = "I love Mariah"
	if DialogueBox != null:
		DialogueBox.hide()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("e"):
		input_pressed.emit()

func _physics_process(delta: float) -> void:
	if !movement_stopped:
		direction = Vector2(0, 0)
		if Input.is_action_pressed("up"):
			direction.y = -1
		if Input.is_action_pressed("down"):
			direction.y = 1
		if Input.is_action_pressed("right"):
			direction.x = 1
		if Input.is_action_pressed("left"):
			direction.x = -1
		position += SPEED * direction.normalized() * delta

	move_and_slide()

func talk(npc_text, npc_name, quest_screen, quest):
	DialogueBox.show()
	npcNameNode.text = npc_name
	movement_stopped = true
	talking = true
	for line in npc_text:
		textNode.text = line
		await wait_for_e()
	var quest_scene_exists = await get_quest_scene(quest_screen, quest)
	if quest_scene_exists:
		return
	end_dialogue()


func end_dialogue():
	await get_tree().process_frame
	DialogueBox.hide()
	movement_stopped = false
	talking = false

func wait_for_e():
	while Input.is_action_pressed("e"):
		await get_tree().process_frame
	while not Input.is_action_just_pressed("e"):
		await get_tree().process_frame

func wait_for_choice():
	while true:
		await get_tree().process_frame

		if Input.is_action_just_pressed("e"):
			return "enter"

		if Input.is_action_just_pressed("q"):
			return "quit"

func enter_quest(quest) -> bool:
	var quest_resource = load(quest)
	if quest_resource is PackedScene:
		# Update global variables
		global.save_data.player_position = position
		global.previous_xp = global.save_data.player_xp
		get_tree().change_scene_to_packed(quest_resource)
		return true
	else:
		return false

func get_quest_scene(quest_screen, quest):
	if ResourceLoader.exists(quest_screen):
		var quest_screen_resource = load(quest_screen)
		if quest_screen_resource is PackedScene:
			DialogueBox.hide()
			var quest_screen_scene = quest_screen_resource.instantiate()
			$"../UI".add_child(quest_screen_scene)
			var result = await wait_for_choice()
			if result == "enter":
				if enter_quest(quest):
					return true
			quest_screen_scene.queue_free()
	return false

# Stop movement
func toggle_movement():
	movement_stopped = !movement_stopped
	HitBox.disabled = !HitBox.disabled
	print(movement_stopped)
