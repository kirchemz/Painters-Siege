extends Area2D

var current_color : String = ""
var environment_shown : bool = false
var wave_finished : bool = false
var start_wave : bool = true

func _process(delta: float) -> void:
	wave()

func _on_area_entered(area: Area2D) -> void:
	if "current_color" in area:
		if current_color == "Forest Green":
			if area.current_color == "White":
				current_color = "Lime Green"
				area.current_color = "Lime Green"
		elif current_color == "Lime Green":
			if area.current_color == "Black":
				current_color = "Forest Green"
				area.current_color = "Forest Green"
		elif current_color == "White":
			if area.current_color == "Black":
				current_color = "Grey"
				area.current_color = "Grey"
		elif current_color == "Red":
			if area.current_color == "Yellow":
				current_color = "Orange"
				area.current_color = "Orange"
			if area.current_color == "White":
				current_color = "Pink"
				area.current_color = "Pink"
		elif current_color == "Blue":
			if area.current_color == "Yellow":
				current_color = "Forest Green"
				area.current_color = "Forest Green"
			elif area.current_color == "White":
				current_color = "Light Blue"
				area.current_color = "Light Blue"
			elif area.current_color == "Black":
				current_color = "Navy"
				area.current_color = "Navy"
			elif area.current_color != "Blue" and area.current_color != "Light Blue" and area.current_color != "Navy" and area.current_color != "Forest Green":
				current_color = "Brown"
				area.current_color = "Brown"
		var paint_instance = self
		var palette
		if current_color == "Red":
			palette = load("res://Sprites/Paint Bucket/Palettes/Red.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Volcano.png")
		if current_color == "Blue":
			palette = load("res://Sprites/Paint Bucket/Palettes/Blue.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Wave.png")
		if current_color == "Lime Green":
			palette = load("res://Sprites/Paint Bucket/Palettes/Lime Green.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Meadow.png")
		if current_color == "Grey":
			palette = load("res://Sprites/Paint Bucket/Palettes/Grey.png")
		if current_color == "Yellow":
			palette = load("res://Sprites/Paint Bucket/Palettes/Yellow.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Cactus.png")
		if current_color == "Pink":
			palette = load("res://Sprites/Paint Bucket/Palettes/Pink.png")
		if current_color == "Forest Green":
			palette = load("res://Sprites/Paint Bucket/Palettes/Forest Green.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Trees.png")
		if current_color == "Black":
			palette = load("res://Sprites/Paint Bucket/Palettes/Black.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Cave.png")
		if current_color == "White":
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Mountains.png")
			palette = load("res://Sprites/Paint Bucket/Palettes/White.png")
		if current_color == "Navy":
			palette = load("res://Sprites/Paint Bucket/Palettes/Navy.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Kelp.png")
		if current_color == "Light Blue":
			palette = load("res://Sprites/Paint Bucket/Palettes/Light Blue.png")
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Glacier.png")
		if current_color == "Orange":
			paint_instance.get_node("Environment").texture = load("res://Sprites/Paint Bucket/Environment/Mesa.png")
			palette = load("res://Sprites/Paint Bucket/Palettes/Orange.png")
		if current_color == "Brown":
			palette = load("res://Sprites/Paint Bucket/Palettes/Brown.png")
		paint_instance.get_node("Sprite2D2").material = PaletteMaterial.new()
		paint_instance.get_node("Sprite2D").material = PaletteMaterial.new()
		paint_instance.get_node("Sprite2D2").material.palette = palette
		paint_instance.get_node("Sprite2D").material.palette = palette
		if $Environment.visible == true:
			environment_shown = true

func wave():
	
	if current_color == "Blue" and environment_shown:
		if randi_range(1, 500) == 16:
			start_wave = true
	
	if start_wave:
		start_wave = false
		if current_color == "Blue":
			if environment_shown == true:
				$Environment.hide()
				$Wave.show()
			$Wave.play("Wave")
			await get_tree().create_timer(0.8).timeout
			$Wave.hide()
