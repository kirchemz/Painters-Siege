extends Node2D
@warning_ignore_start("unused_variable")
@warning_ignore_start("standalone_expression")

var wave : int = 5
var total_enemies : int = wave * 5
var enemies_left : int = total_enemies
var enemy_spawn_points : int = total_enemies/5

func _ready() -> void:
	spawn_enemies()

func _process(_delta: float) -> void:
	pass

func spawn_enemies():
	var directions : Array = [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN	]
	var spawn_direction : Vector2 = directions[randi() % directions.size()]
	
	for i in enemy_spawn_points:
		spawn_direction = directions[randi() % directions.size()]
		
		var marker : Marker2D = Marker2D.new()
		var enemies : int = get_enemies()
		
		if spawn_direction == Vector2.DOWN:
			marker.global_position.y = 275
			marker.global_position.x = randi_range(-525, 525)
		if spawn_direction == Vector2.UP:
			marker.global_position.y = -275
			marker.global_position.x = randi_range(-525, 525)
		if spawn_direction == Vector2.RIGHT:
			marker.global_position.x = 525
			marker.global_position.y = randi_range(-275, 275)
		if spawn_direction == Vector2.LEFT:
			marker.global_position.x = -525
			marker.global_position.y = randi_range(-275, 275)
		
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
