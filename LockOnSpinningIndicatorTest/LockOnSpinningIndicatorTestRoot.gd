extends Control


signal closest_changed(node : Node2D)

var tracked : Array[Node2D]
var closest : Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _process(_delta: float) -> void:
	if tracked.size() > 0:
		if tracked.size() == 1:
			closest = tracked[0]
			closest_changed.emit(closest)
		else:
			if !closest:
				closest = tracked[0]
			for enemy : Node2D in tracked:
				if self.global_position.distance_to(enemy.global_position) < self.global_position.distance_to(closest.global_position):
					closest = enemy
					closest_changed.emit(closest)
	else:
		closest = null
		closest_changed.emit(closest)



func _on_area_2d_area_entered(area: Area2D) -> void:
	var node : Node2D = area.get_parent()
	if node.is_in_group(&"enemies"):
		tracked.append(node)


func _on_area_2d_area_exited(area: Area2D) -> void:
	var node : Node2D = area.get_parent()
	if node.is_in_group(&"enemies"):
		tracked.erase(node)
