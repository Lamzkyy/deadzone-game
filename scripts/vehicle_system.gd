
extends Node3D

@export var vehicle_name: String = "Jeep"
@export var max_health: float = 100.0
@export var max_fuel: float = 100.0
@export var max_speed: float = 25.0
@export var seat_count: int = 4

var health: float
var fuel: float
var current_speed: float = 0.0

func _ready() -> void:
    health = max_health
    fuel = max_fuel

func enter_vehicle() -> bool:
    return fuel > 0.0 and health > 0.0

func consume_fuel(amount: float) -> void:
    fuel = maxf(fuel - amount, 0.0)

func take_damage(amount: float) -> void:
    health = maxf(health - amount, 0.0)

func refuel(amount: float) -> void:
    fuel = minf(fuel + amount, max_fuel)
