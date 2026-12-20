extends Control

var editing_mode : String = ""
var troop_panel : bool = false
var paint_panel : bool = false

func _process(delta: float) -> void:
	$Details/Gold.text = " - " + str(Globals.money)
	$Details/Troops.text = " - " + str(Globals.total_troops)
	
	if editing_mode == "Paint":
		get_parent().get_parent().painting = true
		if not paint_panel:
			paint_panel = true
			var paint = preload("res://UI/paint_edit_panel.tscn")
			var paint_panel = paint.instantiate()
			paint_panel.name = "Editing Panel"
			remove_child($"Editing Panel")
			add_child(paint_panel)
	
	if editing_mode == "Troops":
		if not troop_panel:
			troop_panel = true
			var troops = preload("res://UI/troop_edit_panel.tscn")
			var troops_panel = troops.instantiate()
			troops_panel.name = "Editing Panel"
			remove_child($"Editing Panel")
			add_child(troops_panel)


func _on_paint_pressed() -> void:
	editing_mode = "Paint"


func _on_troops_pressed() -> void:
	editing_mode = "Troops"


func _on_paint_mix_pressed() -> void:
	$"Paint Mix2".show()


func _on_paint_button_down() -> void:
	$Paint.scale = Vector2(1, 1)
func _on_paint_button_up() -> void:
	$Paint.scale = Vector2(1.245, 1.245)

func _on_troops_button_down() -> void:
	$Troops.scale = Vector2(1, 1)
func _on_troops_button_up() -> void:
	$Troops.scale = Vector2(1.245, 1.245)

func _on_paint_mix_button_down() -> void:
	$"Paint Mix".scale = Vector2(1, 1)
func _on_paint_mix_button_up() -> void:
	$"Paint Mix".scale = Vector2(1.245, 1.245)
