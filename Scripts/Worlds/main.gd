extends Node2D
@warning_ignore_start("unused_variable")
@warning_ignore_start("standalone_expression")

var wave : int = Globals.wave
var total_enemies : int = wave * 5
var enemies_left : int = total_enemies
var enemy_spawn_points : int = total_enemies/5
var painting : bool = false
var mouse_in_field : bool = false
var current_color : String = "Red"
var paint_bucket_size : float = 1

func _ready() -> void:
	spawn_enemies()

func _process(_delta: float) -> void:
	if Input.is_action_pressed("Paint") and painting and mouse_in_field and Globals.red_left > 0:
		var paint = preload("res://Scenes/Paint/paint.tscn")
		var paint_instance = paint.instantiate()
		if current_color == "Red":
			Globals.red_left -= paint_bucket_size
		if current_color == "Blue":
			Globals.blue_left -= paint_bucket_size
		if current_color == "Yellow":
			Globals.yellow_left -= paint_bucket_size
		if current_color == "Orange":
			Globals.orange_left -= paint_bucket_size
		if current_color == "Green":
			Globals.green_left -= paint_bucket_size
		if current_color == "Magenta":
			Globals.magenta_left -= paint_bucket_size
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
		
		if randi_range(0, 11) == 6:
				paint_instance.get_node("Environment").show()
		
		paint_instance.get_node("Sprite2D2").material = PaletteMaterial.new()
		paint_instance.get_node("Sprite2D").material = PaletteMaterial.new()
		paint_instance.get_node("Sprite2D2").material.palette = palette
		paint_instance.get_node("Sprite2D").material.palette = palette
		paint_instance.current_color = current_color
		add_child(paint_instance)
		paint_instance.global_position = get_global_mouse_position()

func spawn_enemies():
	var directions : Array = [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN	]
	var spawn_direction : Vector2 = directions[randi() % directions.size()]
	
	for i in enemy_spawn_points:
		spawn_direction = directions[randi() % directions.size()]
		
		var marker : Marker2D = Marker2D.new()
		var enemies : int = get_enemies()
		
		if spawn_direction == Vector2.DOWN:
			marker.global_position.y = 157
			marker.global_position.x = randi_range(-347, 540)
		if spawn_direction == Vector2.UP:
			marker.global_position.y = -275
			marker.global_position.x = randi_range(-347, 540)
		if spawn_direction == Vector2.RIGHT:
			marker.global_position.x = 540
			marker.global_position.y = randi_range(-275, 157)
		if spawn_direction == Vector2.LEFT:
			marker.global_position.x = -347
			marker.global_position.y = randi_range(-275, 157)
		
		while enemies_left - enemies < 0:
			enemies -= 1
		
		if i == enemy_spawn_points - 1:
			if enemies_left - enemies > 0:
				enemies += enemies_left - enemies
		
		var spawn_point = preload("res://Scenes/Spawn Point/spawn_point.tscn")
		var spawn_point_instance = spawn_point.instantiate()
		spawn_point_instance.global_position = marker.global_position
		spawn_point_instance.enemies = enemies
		enemies_left -= enemies
		if enemies != 0:
			add_child(spawn_point_instance)

func get_enemies():
	var enemies : int = 5
	
	if randf() > 0.66:
		if enemies + 1 <= enemies_left:
				if enemies + 2 <= enemies_left:
					randomize()
					if randf() > 0.66:
						if enemies + 3 <= enemies_left:
							randomize()
							if randf() > 0.66:
								if enemies + 4 <= enemies_left:
									randomize()
									if randf() > 0.66:
										if enemies + 5 <= enemies_left:
											randomize()
											if randf() > 0.66:
												enemies += 5
											else:
												enemies += 4
										else:
											enemies += 4
									else:
										enemies += 3
								else:
									enemies += 3
							else:
								enemies += 2
						else:
							enemies += 2
					else:
						enemies += 1
				else:
					enemies += 1
	elif enemies - 1 <= enemies_left:
		randomize()
		if randf() > 0.66:
			if enemies - 2 <= enemies_left:
				randomize()
				if randf() > 0.66:
					if enemies - 3 <= enemies_left:
						randomize()
						if randf() > 0.66:
							if enemies - 4 <= enemies_left:
								randomize()
								if randf() > 0.66:
									enemies -= 4
								else:
									enemies -= 3
							else:
								enemies -= 3
						else:
							enemies -= 2
					else:
						enemies -= 2
				else:
					enemies -= 1
			else:
				enemies -= 1
	
	return enemies

func _on_field_mouse_entered() -> void:
	mouse_in_field = true

func _on_field_mouse_exited() -> void:
	mouse_in_field = false
