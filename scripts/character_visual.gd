
extends Node3D

@export var character_name: String = "Crane"
@export var body_color: Color = Color(0.85, 0.85, 0.9)
@export var hair_color: Color = Color(0.08, 0.06, 0.05)

func _ready() -> void:
	create_character()

func create_character() -> void:
	# Body
	var body := MeshInstance3D.new()
	var body_mesh := CapsuleMesh.new()
	body_mesh.radius = 0.35
	body_mesh.height = 1.5
	body.mesh = body_mesh
	body.position.y = 1.0

	var body_material := StandardMaterial3D.new()
	body_material.albedo_color = body_color
	body.material_override = body_material
	add_child(body)

	# Head
	var head := MeshInstance3D.new()
	var head_mesh := SphereMesh.new()
	head_mesh.radius = 0.28
	head.mesh = head_mesh
	head.position.y = 2.0

	var skin_material := StandardMaterial3D.new()
	skin_material.albedo_color = Color(0.85, 0.68, 0.55)
	head.material_override = skin_material
	add_child(head)

	# Hair
	var hair := MeshInstance3D.new()
	var hair_mesh := SphereMesh.new()
	hair_mesh.radius = 0.29
	hair.mesh = hair_mesh
	hair.position.y = 2.15

	var hair_material := StandardMaterial3D.new()
	hair_material.albedo_color = hair_color
	hair.material_override = hair_material
	add_child(hair)
