extends NinePatchRect

func _process(_delta: float) -> void:
	$Label.text = "- " + str(Globals.troops_left)

func _on_troops_pressed() -> void:
	get_parent().get_parent().get_parent().troop_eraser = false
	get_parent().get_parent().get_parent().troops_edit = true

func _on_troops_button_down() -> void:
	$Troops.offset_transform_scale = Vector2(0.8, 0.8)

func _on_troops_button_up() -> void:
	$Troops.offset_transform_scale = Vector2(1, 1)


func _on_erase_pressed() -> void:
	get_parent().get_parent().get_parent().troops_edit = false
	get_parent().get_parent().get_parent().troop_eraser = true


func _on_erase_button_down() -> void:
	$Erase.offset_transform_scale = Vector2(0.8, 0.8)


func _on_erase_button_up() -> void:
	$Erase.offset_transform_scale = Vector2(1, 1)
