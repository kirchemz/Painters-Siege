extends Node2D
@warning_ignore_start("unused_variable")
@warning_ignore_start("standalone_expression")

var enemies : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label.text = str(enemies)

func _on_spawn_area_entered(area: Area2D) -> void:
	if area.name == "Spawn":
		var spawn = area
		enemies += spawn.get_parent().enemies
		get_parent().remove_child(spawn.get_parent())
