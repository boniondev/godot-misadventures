extends Control

var rng_seed     : int = "Sfdkjlsdnfgdfdfhujlteiule53453".hash()

const OBSTACLE_1 : PackedScene = preload("uid://bpkrlnpm132xx")
const OBSTACLE_2 : PackedScene = preload("uid://b5vybjobgeghy")
const CHASER = preload("uid://dhg0pmwbr4pws")

var thread : Thread

func _enter_tree() -> void:
	seed(rng_seed)
	print("Spawning obstacles...")
	var time : int = Time.get_ticks_msec()
	spawn_obstacles()
	print("Took " + str(Time.get_ticks_msec() - time) + "ms.")
	time = Time.get_ticks_msec()
	spawn_enemies()
	print("Took " + str(Time.get_ticks_msec() - time) + "ms.")
	print("Creating thread...")
	time = Time.get_ticks_msec()
	thread = Thread.new()
	print("Took " + str(Time.get_ticks_msec() - time) + "ms.")
	print("Waiting for ready...")

func _ready() -> void:
	print("Ready.")
	$NavigationRegion2D.bake_navigation_polygon(false)
	print("Activating pathfinding...")
	for chaser in get_tree().get_nodes_in_group("chasers"):
		chaser.set_target($Target.position)

func spawn_obstacles() -> void:
	for i : int in range(50):
		var new_obstacle : Node2D = OBSTACLE_1.instantiate()
		$NavigationRegion2D.add_child(new_obstacle)
		new_obstacle.position = Vector2(randf_range(0,1920),randf_range(0,1080))
		new_obstacle.rotation_degrees = randi_range(0,359)
	for i : int in range(50):
		var new_obstacle : Node2D = OBSTACLE_2.instantiate()
		$NavigationRegion2D.add_child(new_obstacle)
		new_obstacle.position = Vector2(randf_range(0,1920),randf_range(0,1080))
		new_obstacle.rotation_degrees = randi_range(0,359)


func spawn_enemies() -> void:
	pass
	for i : int in range(100):
		var new_enemy : Node2D = CHASER.instantiate()
		new_enemy.position = Vector2($chaser_spawn_point_1.position.x + randf_range(-50,50), $chaser_spawn_point_1.position.y + randf_range(-50,50))
		self.add_child(new_enemy)
	for i : int in range(100):
		var new_enemy : Node2D = CHASER.instantiate()
		new_enemy.position = Vector2($chaser_spawn_point_2.position.x + randf_range(-50,50), $chaser_spawn_point_2.position.y + randf_range(-50,50))
		self.add_child(new_enemy)
	for i : int in range(100):
		var new_enemy : Node2D = CHASER.instantiate()
		new_enemy.position = Vector2($chaser_spawn_point_3.position.x + randf_range(-50,50), $chaser_spawn_point_3.position.y + randf_range(-50,50))
		self.add_child(new_enemy)
	for i : int in range(100):
		var new_enemy : Node2D = CHASER.instantiate()
		new_enemy.position = Vector2($chaser_spawn_point_4.position.x + randf_range(-50,50), $chaser_spawn_point_4.position.y + randf_range(-50,50))
		self.add_child(new_enemy)


func _on_target_position_changed() -> void:
	thread.start(trigger_thread.bind($Target))

func trigger_thread(pos : Vector2) -> void:
	for chaser in get_tree().get_nodes_in_group("chasers"):
		chaser.set_target(pos)
