extends Control


#Independently of their parent rotation:
#IndicatorPiece1 should move towards negative X (left)
#IndicatorPiece2 should move towards positive X (right)
#IndicatorPiece3 should move towards negative Y (up)
#IndicatorPiece4 should move towards positive Y (down)
#When fading out
@onready var indicatorpiece1              : Control = $IndicatorPiece1
@onready var indicatorpiece2              : Control = $IndicatorPiece2
@onready var indicatorpiece3              : Control = $IndicatorPiece3
@onready var indicatorpiece4              : Control = $IndicatorPiece4
@onready var indicatorpiece1_original_pos : Vector2 = indicatorpiece1.position
@onready var indicatorpiece2_original_pos : Vector2 = indicatorpiece2.position
@onready var indicatorpiece3_original_pos : Vector2 = indicatorpiece3.position
@onready var indicatorpiece4_original_pos : Vector2 = indicatorpiece4.position

#The order of DIRECTION must be the same as indicator_pieces
const DIRECTION : PackedVector2Array = [
	Vector2.LEFT,
	Vector2.RIGHT,
	Vector2.UP,
	Vector2.DOWN,
]

var indicator_pieces       : Array[Control]
var indicator_original_pos : Array[Vector2]

var piecetweener : Tween
var selftweener  : Tween

const TWEEN_INDICATOR_LOCKON_MOVEMENT_DURATION : float =   0.25
const TWEEN_INDICATOR_PIECE_DURATION           : float =   0.5
const TWEEN_DISTANCE                           : float = 150

const MIN_ROTATION_SPEED : float = 0
const MAX_ROTATION_SPEED : float = 5


func _ready() -> void:
	indicator_pieces.append_array([
		indicatorpiece1,
		indicatorpiece2,
		indicatorpiece3,
		indicatorpiece4,
	])
	indicator_original_pos.append_array([
		indicatorpiece1_original_pos,
		indicatorpiece2_original_pos,
		indicatorpiece3_original_pos,
		indicatorpiece4_original_pos
		])
	animate_lock_lost()


func _process(_delta: float) -> void:
	var weight : float = 1 - ((indicatorpiece1_original_pos.x - indicatorpiece1.position.x) / TWEEN_DISTANCE)
	#print("weight is " + str(weight))
	self.rotation_degrees += lerp(MIN_ROTATION_SPEED,MAX_ROTATION_SPEED,weight)


func animate_lock_on(node : Node2D) -> void:
	selftweener = self.create_tween()
	selftweener.tween_property(self, ^"global_position", node.global_position, TWEEN_INDICATOR_PIECE_DURATION)
	_fade_in()


func animate_lock_lost() -> void:
	selftweener = self.create_tween()
	selftweener.tween_property(self, ^"global_position", Vector2(1920/2.0,1080/2.0), TWEEN_INDICATOR_PIECE_DURATION)
	_fade_out()


func _fade_in() -> void:
	piecetweener = self.create_tween()
	piecetweener.set_parallel(true)
	var index : int = 0
	for indicatorpiece : Control in indicator_pieces:
		piecetweener.tween_property(indicatorpiece, ^"modulate", Color(1,1,1,1), TWEEN_INDICATOR_PIECE_DURATION)
		piecetweener.tween_property(indicatorpiece, ^"position", indicator_original_pos[index], TWEEN_INDICATOR_PIECE_DURATION)
		index += 1


func _fade_out() -> void:
	piecetweener = self.create_tween()
	piecetweener.set_parallel(true)
	var index : int = 0
	for indicatorpiece : Control in indicator_pieces:
		piecetweener.tween_property(indicatorpiece, ^"modulate", Color(1,1,1,0), TWEEN_INDICATOR_PIECE_DURATION)
		piecetweener.tween_property(indicatorpiece, ^"position", indicator_original_pos[index] + TWEEN_DISTANCE * DIRECTION[index] , TWEEN_INDICATOR_PIECE_DURATION)
		index += 1


func _on_lock_on_spinning_indicator_test_closest_changed(node: Node2D) -> void:
	if node:
		animate_lock_on(node)
	else:
		animate_lock_lost()
