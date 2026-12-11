
extends Node

var max_health: float = 100.0
var health: float = 100.0
var armor: float = 0.0

signal health_changed(value: float)
signal player_eliminated

func take_damage(amount: float) -> void:
    var remaining := amount

    var absorbed: float = minf(armor, remaining)
    armor -= absorbed
    remaining -= absorbed

    health = maxf(health - remaining, 0.0)
    health_changed.emit(health)

    if health <= 0.0:
        player_eliminated.emit()

func heal(amount: float) -> void:
    health = minf(health + amount, max_health)
    health_changed.emit(health)

func add_armor(amount: float) -> void:
    armor = clampf(armor + amount, 0.0, 100.0)
