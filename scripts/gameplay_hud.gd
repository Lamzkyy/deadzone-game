
extends CanvasLayer

var health_bar: ProgressBar
var armor_bar: ProgressBar
var ammo_label: Label
var zone_label: Label

func _ready() -> void:
    create_hud()

func create_hud() -> void:
    health_bar = ProgressBar.new()
    health_bar.position = Vector2(30, 620)
    health_bar.size = Vector2(220, 22)
    health_bar.max_value = 100
    health_bar.value = 100
    add_child(health_bar)

    armor_bar = ProgressBar.new()
    armor_bar.position = Vector2(30, 590)
    armor_bar.size = Vector2(220, 18)
    armor_bar.max_value = 100
    armor_bar.value = 0
    add_child(armor_bar)

    ammo_label = Label.new()
    ammo_label.text = "30 / 120"
    ammo_label.position = Vector2(1080, 620)
    add_child(ammo_label)

    zone_label = Label.new()
    zone_label.text = "SAFE ZONE"
    zone_label.position = Vector2(30, 30)
    add_child(zone_label)

func update_health(value: float) -> void:
    health_bar.value = value

func update_armor(value: float) -> void:
    armor_bar.value = value

func update_ammo(current: int, reserve: int) -> void:
    ammo_label.text = str(current) + " / " + str(reserve)
