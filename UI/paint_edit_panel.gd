extends NinePatchRect

var current_color : String = "Red"

func _process(delta: float) -> void:
	get_parent().get_parent().get_parent().current_color = current_color
	$"Red Outline".hide()
	$"Blue Outline".hide()
	$"Yellow Outline".hide()
	$"Green Outline".hide()
	$"Orange Outline".hide()
	$"Magenta Outline".hide()
	$Red/Red.value = Globals.red_left
	$Blue/Blue.value = Globals.blue_left
	$Yellow/Yellow.value = Globals.yellow_left
	$Green/Green.value = Globals.green_left
	$Orange/Orange.value = Globals.orange_left
	$Magenta/Magenta.value = Globals.magenta_left
	get_node(current_color + " Outline").show()

func _on_red_pressed() -> void:
	current_color = "Red"


func _on_blue_pressed() -> void:
	current_color = "Blue"


func _on_yellow_pressed() -> void:
	current_color = "Yellow"


func _on_green_pressed() -> void:
	current_color = "Green"


func _on_orange_pressed() -> void:
	current_color = "Orange"


func _on_magenta_pressed() -> void:
	current_color = "Magenta"
