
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
    subtitle.add_theme_font_size_override("font_size", 16)
    add_child(subtitle)

    var buttons := ["PLAY", "INVENTORY", "CHARACTERS", "SETTINGS", "STORE"]

    for i in range(buttons.size()):
        var button := Button.new()
        button.text = buttons[i]
        button.position = Vector2(45, 160 + i * 65)
        button.custom_minimum_size = Vector2(220, 48)
        add_child(button)
