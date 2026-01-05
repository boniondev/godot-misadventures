class_name Runner extends Node2D

var avoid : Array[Seeker] #Seekers to keep track of, they are in LOS
var speed : float = 1.5

func _physics_process(_delta: float) -> void:
	if avoid.size() > 0:
		var direction : Vector2 = move_away()
		self.global_position = self.global_position + (direction * speed)


func _on_LOS_enter(area: Area2D) -> void:
	if area.get_parent().is_in_group("Seeker"):
		var seeker : Seeker = area.get_parent()
		avoid.append(seeker)

func _on_LOS_exit(area: Area2D) -> void:
		if area.get_parent().is_in_group("Seeker"):
			var seeker : Seeker = area.get_parent()
			avoid.erase(seeker)


func move_away() -> Vector2:
	var final_vector : Vector2 = Vector2.ZERO
	for seeker : Seeker in avoid:
		var vec      : Vector2 = self.global_position - seeker.global_position
		var distance : float   = vec.length()
		final_vector = final_vector + vec.normalized() * (1/distance)
	return final_vector.normalized()
