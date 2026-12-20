extends Area2D

var current_color : String = ""

func _on_area_entered(area: Area2D) -> void:
	if "current_color" in area:
		if current_color == "Blue":
			if area.current_color == "Yellow":
				current_color = "Green"
				area.current_color = "Green"
			elif area.current_color != "Blue" and area.current_color != "Green":
				current_color = "Brown"
				area.current_color = "Brown"
		var paint_instance = self
		var palette
		if current_color == "Red":
			palette = load("res://Sprites/Paint Bucket/Palettes/Red.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Volcano.png")
		if current_color == "Blue":
			palette = load("res://Sprites/Paint Bucket/Palettes/Blue.png")
		if current_color == "Yellow":
			palette = load("res://Sprites/Paint Bucket/Palettes/Yellow.png")
		if current_color == "Green":
			palette = load("res://Sprites/Paint Bucket/Palettes/Green.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Trees.png")
		if current_color == "Orange":
			palette = load("res://Sprites/Paint Bucket/Palettes/Orange.png")
		if current_color == "Magenta":
			palette = load("res://Sprites/Paint Bucket/Palettes/Magneta.png")
		if current_color == "Brown":
			palette = load("res://Sprites/Paint Bucket/Palettes/Brown.png")
		paint_instance.get_node("Sprite2D2").material = PaletteMaterial.new()
		paint_instance.get_node("Sprite2D").material = PaletteMaterial.new()
		paint_instance.get_node("Sprite2D2").material.palette = palette
		paint_instance.get_node("Sprite2D").material.palette = palette
