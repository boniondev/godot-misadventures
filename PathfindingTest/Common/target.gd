extends Node2D

signal position_changed
var target = Vector2(0,0)


func _on_timer_timeout() -> void:
	target = Vector2(randf_range(0+64,1920-64),randf_range(0+64,1080-64))

func _physics_process(delta: float) -> void:
	self.position = self.position.move_toward(target,15)
	position_changed.emit()
