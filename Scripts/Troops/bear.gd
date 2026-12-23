extends CharacterBody2D

var speed : int = 150

var moving : bool = false
var attacking : bool = false
var idle : bool = true

func _process(delta: float) -> void:
	if not moving:
		idle = false
		moving = true
		get_random_position()
	
	move_and_slide()

func get_random_position():
	var rand_pos : Vector2 = Vector2.ZERO
	rand_pos = Vector2(randi(), randi())
	var direction = global_position.direction_to(rand_pos)
	look_at(rand_pos)
	velocity = direction * speed
	move_and_slide()

func _on_button_pressed() -> void:
	if get_parent().troop_eraser:
		Globals.troops_left += 1
		queue_free()
