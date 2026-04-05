extends CharacterBody2D

@onready var RightRay = $RightRay
@onready var LeftRay = $LeftRay
@onready var UpRay = $UpRay

const ACCELERATION = 800.0
const DECELERATION = 1000.0
const MAX_SPEED = 150.0
const GRAVITY = 600.0

# Unlockable Abilities
var jump_unlocked : bool
var sprint_unlocked: bool

var jump_height = 400.0
var movement_stopped : bool = false
var speed : Vector2 = Vector2.ZERO
var max_speed_factor : float = 1.0
var target_speed : float

func _ready() -> void:
	get_abilities()

func _physics_process(delta: float) -> void:
	# Check if movement is paused
	if !movement_stopped:
		
		# Left and Right Movement
		target_speed = 0
		
		# Handles sprinting
		max_speed_factor = 1.0
		if sprint_unlocked and Input.is_action_pressed("shift"):
			max_speed_factor = 3.0
		
		if Input.is_action_pressed("right"):
			target_speed = MAX_SPEED * max_speed_factor
			if !Input.is_action_pressed("shift") and speed.x > MAX_SPEED * max_speed_factor:
				speed.x = move_toward(speed.x, target_speed, DECELERATION * delta)
			else:
				speed.x = move_toward(speed.x, target_speed, ACCELERATION * delta)
		elif Input.is_action_pressed("left"):
			target_speed = -MAX_SPEED * max_speed_factor
			if !Input.is_action_pressed("shift") and speed.x < -MAX_SPEED * max_speed_factor:
				speed.x = move_toward(speed.x, target_speed, DECELERATION * delta)
			else:
				speed.x = move_toward(speed.x, target_speed, ACCELERATION * delta)
		else:
			speed.x = move_toward(speed.x, 0.0, DECELERATION * delta)
		
		# Handle bumping into wall or ceiling
		if is_touching_left_wall() and speed.x < 0:
			speed.x = 0
		if is_touching_right_wall() and speed.x > 0:
			speed.x = 0
		if is_touching_ceiling() and speed.y < 0:
			speed.y = 0
		
		# Gravity
		if not is_on_floor():
			speed.y += GRAVITY * delta
		else:
			speed.y = 0
		
		# Jumping
		if jump_unlocked and Input.is_action_just_pressed("up") and is_on_floor():
			speed.y -= jump_height
		
		# Makes movement possible
		velocity = speed
		move_and_slide()

# Collision functions
func is_touching_left_wall() -> bool:
	if is_on_wall():
		for ray in get_tree().get_nodes_in_group("left_ray"):
			if ray.is_colliding():
				return true
	return false
func is_touching_right_wall() -> bool:
	if is_on_wall():
		for ray in get_tree().get_nodes_in_group("right_ray"):
			if ray.is_colliding():
				return true
	return false
func is_touching_ceiling() -> bool:
	if is_on_ceiling():
		for ray in get_tree().get_nodes_in_group("up_ray"):
			if ray.is_colliding():
				return true
	return false

# Turn on unlocked abilities
func get_abilities():
	jump_unlocked = global.save_data.jump_unlocked
	sprint_unlocked = global.save_data.sprint_unlocked
