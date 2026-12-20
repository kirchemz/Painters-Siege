extends Control



func _on_exit_pressed() -> void:
	hide()


func _on_green_pressed() -> void:
	Globals.blue_left -= $"Mixer/Green Paint/Green Value".value / 2
	Globals.yellow_left -= $"Mixer/Green Paint/Green Value".value / 2
	Globals.green_left += $"Mixer/Green Paint/Green Value".value


func _on_orange_pressed() -> void:
	Globals.red_left -= $"Mixer/Orange Paint/Orange Value".value / 2
	Globals.yellow_left -= $"Mixer/Orange Paint/Orange Value".value / 2
	Globals.orange_left += $"Mixer/Orange Paint/Orange Value".value


func _on_magenta_pressed() -> void:
	Globals.blue_left -= $"Mixer/Magenta Paint/Magenta Value".value / 2
	Globals.red_left -= $"Mixer/Magenta Paint/Magenta Value".value / 2
	Globals.magenta_left += $"Mixer/Magenta Paint/Magenta Value".value
