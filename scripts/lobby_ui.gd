
extends CanvasLayer

func _ready() -> void:
    var title := Label.new()
    title.text = "DEADZONE"
    title.position = Vector2(40, 35)
    title.add_theme_font_size_override("font_size", 48)
    add_child(title)

    var subtitle := Label.new()
    subtitle.text = "SURVIVE. FIGHT. DOMINATE."
    subtitle.position = Vector2(45, 90)
    add_child(subtitle)

    var play := Button.new()
    play.text = "PLAY"
    play.position = Vector2(45, 160)
    play.custom_minimum_size = Vector2(220, 55)
    play.pressed.connect(_on_play_pressed)
    add_child(play)

    var other_buttons := ["INVENTORY", "CHARACTERS", "SETTINGS", "STORE"]

    for i in range(other_buttons.size()):
        var button := Button.new()
        button.text = other_buttons[i]
        button.position = Vector2(45, 225 + i * 60)
        button.custom_minimum_size = Vector2(220, 48)
        add_child(button)

func _on_play_pressed() -> void:
    get_tree().change_scene_to_file("res://scenes/game.tscn")
