
extends Node3D

@export var character_name: String = "Crane"
@export var body_color: Color = Color(0.85, 0.85, 0.9)
@export var hair_color: Color = Color(0.08, 0.06, 0.05)

func _ready() -> void:
    create_character()

func create_character() -> void:
    var body := MeshInstance3D.new()
    var body_mesh := CapsuleMesh.new()
    body_mesh.radius = 0.35
    body_mesh.height = 1.5
    body.mesh = body_mesh
    body.position.y = 1.0

    var material := StandardMaterial3D.new()
    material.albedo_color = body_color
    body.material_override = material
    add_child(body)

    var head := MeshInstance3D.new()
    var head_mesh := SphereMesh.new()
    head_mesh.radius = 0.28
    head.mesh = head_mesh
    head.position.y = 2.0
    add_child(head)

    var hair := MeshInstance3D.new()
    var hair_mesh := SphereMesh.new()
    hair_mesh.radius = 0.29
    hair.mesh = hair_mesh
    hair.position.y = 2.15

    var hair_material := StandardMaterial3D.new()
    hair_material.albedo_color = hair_color
    hair.material_override = hair_material
    add_child(hair)
