extends Node2D

func _enter_tree() -> void:
	self.set_physics_process(false)

func set_target(pos : Vector2):
	$NavigationAgent2D.target_position = pos
	self.set_physics_process(true)

func _physics_process(delta: float) -> void:
	var move_towards : Vector2 = $NavigationAgent2D.get_next_path_position()
	self.position = self.position.move_toward(move_towards, 1)
