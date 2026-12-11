
extends Node3D

@export var initial_radius: float = 1000.0
@export var final_radius: float = 50.0
@export var shrink_duration: float = 300.0

var current_radius: float
var elapsed_time: float = 0.0

signal zone_updated(radius: float)

func _ready() -> void:
    current_radius = initial_radius

func _process(delta: float) -> void:
    if elapsed_time >= shrink_duration:
        return

    elapsed_time += delta
    var progress: float = clampf(elapsed_time / shrink_duration, 0.0, 1.0)

    current_radius = lerpf(initial_radius, final_radius, progress)
    zone_updated.emit(current_radius)

func is_inside_zone(player_position: Vector3) -> bool:
    var distance := Vector2(player_position.x, player_position.z).length()
    return distance <= current_radius
