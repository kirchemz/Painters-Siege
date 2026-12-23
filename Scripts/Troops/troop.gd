extends CharacterBody2D

var troop_type : String = "Base"

func _process(delta: float) -> void:
	if troop_type == "Rabbit":
		var rabbit = preload("res://Scenes/Troops/rabbit.tscn")
		var rabbit_instance = rabbit.instantiate()
		rabbit_instance.global_position = global_position
		get_parent().add_child(rabbit_instance)
		queue_free()
	if troop_type == "Bear":
		var rabbit = preload("res://Scenes/Troops/bear.tscn")
		var rabbit_instance = rabbit.instantiate()
		rabbit_instance.global_position = global_position
		get_parent().add_child(rabbit_instance)
		queue_free()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if "environment_shown" in area:
		if area.current_color == "Lime Green":
			troop_type = "Rabbit"
		if area.current_color == "Forest Green":
			troop_type = "Bear"


func _on_button_pressed() -> void:
	if get_parent().troop_eraser:
		Globals.troops_left += 1
		queue_free()
