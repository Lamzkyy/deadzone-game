
extends Node

var inventory: Array[Dictionary] = []
var max_slots: int = 20

signal inventory_updated

func add_item(item_name: String, amount: int = 1) -> bool:
    if inventory.size() >= max_slots:
        return false

    inventory.append({
        "name": item_name,
        "amount": amount
    })

    inventory_updated.emit()
    return true

func remove_item(item_name: String) -> void:
    for i in range(inventory.size()):
        if inventory[i]["name"] == item_name:
            inventory.remove_at(i)
            inventory_updated.emit()
            return

func get_inventory() -> Array[Dictionary]:
    return inventory
