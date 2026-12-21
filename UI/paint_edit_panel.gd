extends NinePatchRect

var current_color : String = "Red"

func _process(delta: float) -> void:
	get_parent().get_parent().get_parent().current_color = current_color
	$"Red Outline".hide()
	$"Blue Outline".hide()
	$"Yellow Outline".hide()
	$"Green Outline".hide()
	$"Navy Outline".hide()
	$"White Outline".hide()
	$"Black Outline".hide()
	$"Light Blue Outline".hide()
	$Red/Red.value = Globals.red_left
	$Blue/Blue.value = Globals.blue_left
	$Yellow/Yellow.value = Globals.yellow_left
	$Green/Green.value = Globals.green_left
	$Navy/Navy.value = Globals.navy_left
	$White/White.value = Globals.white_left
	get_node(current_color + " Outline").show()

func _on_red_pressed() -> void:
	current_color = "Red"

func _on_blue_pressed() -> void:
	current_color = "Blue"

func _on_yellow_pressed() -> void:
	current_color = "Yellow"

func _on_green_pressed() -> void:
	current_color = "Green"

func _on_white_pressed() -> void:
	current_color = "White"


func _on_navy_pressed() -> void:
	current_color = "Navy"


func _on_light_blue_pressed() -> void:
	current_color = "Light Blue"


func _on_black_pressed() -> void:
	current_color = "Black"
