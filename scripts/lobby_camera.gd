
extends Camera3D

@export var target_position := Vector3(0, 1.2, 0)
@export var camera_distance := 8.0
@export var camera_height := 3.5

func _ready() -> void:
    update_camera()

func update_camera() -> void:
    position = target_position + Vector3(0, camera_height, camera_distance)
    look_at(target_position, Vector3.UP)
