extends Node2D

@onready var label : RichTextLabel = $"../RichTextLabel"

const max_turn : float = 5
const speed = 10


func _physics_process(_delta: float) -> void:
	var global_target = get_global_mouse_position()
	var needed_turn = wrapf((global_target - global_position).angle() - rotation, -PI, PI)
	label.append_text("needed_turn is " + str(rad_to_deg(needed_turn)) + "\n")
	rotation += clamp(needed_turn, -deg_to_rad(max_turn), deg_to_rad(max_turn))
	global_position += Vector2.RIGHT.rotated(rotation) * speed
