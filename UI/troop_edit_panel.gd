extends NinePatchRect

func _process(_delta: float) -> void:
	$Label.text = "- " + str(Globals.troops_left)

func _on_troops_pressed() -> void:
	pass

func _on_troops_button_down() -> void:
	$Troops.offset_transform_scale = Vector2(0.8, 0.8)

func _on_troops_button_up() -> void:
	$Troops.offset_transform_scale = Vector2(1, 1)
