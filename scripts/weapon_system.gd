
extends Node

var weapon_name: String = "Assault Rifle"
var damage: float = 25.0
var magazine_size: int = 30
var ammo: int = 30
var reserve_ammo: int = 120
var is_reloading: bool = false

signal ammo_changed(current: int, reserve: int)

func fire() -> bool:
    if is_reloading or ammo <= 0:
        return false

    ammo -= 1
    ammo_changed.emit(ammo, reserve_ammo)
    return true

func reload() -> void:
    if is_reloading or ammo >= magazine_size or reserve_ammo <= 0:
        return

    is_reloading = true
    var needed: int = magazine_size - ammo
    var loaded: int = mini(needed, reserve_ammo)

    ammo += loaded
    reserve_ammo -= loaded
    is_reloading = false

    ammo_changed.emit(ammo, reserve_ammo)
