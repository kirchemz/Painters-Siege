extends CharacterBody2D



func _on_button_pressed() -> void:
	if get_parent().troop_eraser:
		Globals.troops_left += 1
		queue_free()
