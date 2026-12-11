
extends Node

var match_started: bool = false
var players_alive: int = 50
var match_time: float = 0.0

func start_match() -> void:
    match_started = true
    players_alive = 50
    match_time = 0.0
    print("DEADZONE MATCH STARTED")

func _process(delta: float) -> void:
    if match_started:
        match_time += delta

func end_match() -> void:
    match_started = false
    print("MATCH FINISHED")
