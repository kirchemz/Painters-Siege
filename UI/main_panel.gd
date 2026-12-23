extends Control

var editing_mode : String = ""
var troop_panel : bool = false
var paint_panel : bool = false

func _process(delta: float) -> void:
	$Details/Gold.text = " - " + str(Globals.money)
	$Details/Troops.text = " - " + str(Globals.total_troops)
	
	if editing_mode == "Paint":
		get_parent().get_parent().painting = true
		$"Editing Panel".hide()
		$"Paint Edit Panel".show()
		$"Troop Edit Panel".hide()
		
	
	if editing_mode == "Troops":
		get_parent().get_parent().painting = false
		$"Editing Panel".hide()
		$"Paint Edit Panel".hide()
		$"Troop Edit Panel".show()


func _on_paint_pressed() -> void:
	editing_mode = "Paint"
	get_parent().get_parent().painting = true
	get_parent().get_parent().troops_edit = false


func _on_troops_pressed() -> void:
	editing_mode = "Troops"
	get_parent().get_parent().painting = false
	get_parent().get_parent().troops_edit = false

func _on_paint_button_down() -> void:
	$Paint.scale = Vector2(1, 1)
func _on_paint_button_up() -> void:
	$Paint.scale = Vector2(1.245, 1.245)

func _on_troops_button_down() -> void:
	$Troops.scale = Vector2(1, 1)
func _on_troops_button_up() -> void:
	$Troops.scale = Vector2(1.245, 1.245)
