
extends CharacterBody3D

@export var walk_speed: float = 3.0
@export var move_speed: float = 5.0
@export var sprint_speed: float = 8.0
@export var jump_velocity: float = 4.5
@export var acceleration: float = 12.0

var gravity: float = 9.8
var max_health: float = 100.0
var health: float = 100.0
var armor: float = 0.0

signal health_changed(value: float)
signal armor_changed(value: float)

func take_damage(amount: float) -> void:
	var damage_left := maxf(amount, 0.0)
	var absorbed := minf(armor, damage_left)

	armor -= absorbed
	damage_left -= absorbed
	health = maxf(health - damage_left, 0.0)

	health_changed.emit(health)
	armor_changed.emit(armor)

func heal(amount: float) -> void:
	health = minf(health + maxf(amount, 0.0), max_health)
	health_changed.emit(health)

func add_armor(amount: float) -> void:
	armor = clampf(armor + maxf(amount, 0.0), 0.0, 100.0)
	armor_changed.emit(armor)
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	var input_dir := Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
		"ui_down"
	)

	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()

	var target_speed := move_speed

	if Input.is_action_pressed("sprint"):
		target_speed = sprint_speed
	elif Input.is_action_pressed("walk"):
		target_speed = walk_speed

	if direction != Vector3.ZERO:
		velocity.x = move_toward(velocity.x, direction.x * target_speed, acceleration * delta)
		velocity.z = move_toward(velocity.z, direction.z * target_speed, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)
		velocity.z = move_toward(velocity.z, 0.0, acceleration * delta)

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	move_and_slide()
