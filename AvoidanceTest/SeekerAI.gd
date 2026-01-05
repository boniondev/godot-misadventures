class_name Seeker extends Node2D

var target : Runner
var speed  : float  = 1


func _physics_process(_delta: float) -> void:
	if target:
		self.global_position = self.global_position.move_toward(target.global_position,1)


func _on_LOS_enter(area: Area2D) -> void:
	if area.get_parent() is Runner:
		target = area.get_parent()

func _on_LOS_exit(area: Area2D) -> void:
	if area.get_parent() is Runner:
		target = null
