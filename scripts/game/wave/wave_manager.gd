class_name WaveManager
extends Node

signal wave_started
signal all_enemies_dead

@onready var spawn_timer = $SpawnTimer
var random = RandomNumberGenerator.new()

func _ready() -> void:
	EnemyData.enemy_died.connect(_on_enemy_dead)
	await get_tree().create_timer(2.0).timeout
	spawn_wave()


var current_wave: int = 1;
var spawning = false
var spawnidx = 0

var spawnables: Array[int]
var spawners: Array[Node]

func generate_wave(wave_number:int) -> Array[int]:
	var res:Array[int]
	var total_values = wave_number * 5
	for enemy_type in EnemyData.ENEMY_VALUES:
		for i in range(round(total_values/EnemyData.ENEMY_VALUES[enemy_type])):
			res.append(enemy_type)
	return res
	
func can_spawn_wave() -> bool:
	if spawning == true:
		print("Trying to spawn a wave when spawning another wave.")
		return false
	if get_tree().get_nodes_in_group("wave_spawners").is_empty():
		print("No spawners.")
		return false
		
	return true
	

func advance_wave():
	if can_spawn_wave():
		current_wave += 1
		spawn_wave()

func spawn_wave():
	if spawning == true:
		print("Trying to spawn a wave when spawning another wave.")
		return
	spawnidx = 0
	spawnables = generate_wave(current_wave)
	spawners = get_tree().get_nodes_in_group("wave_spawners")
	if spawners.is_empty():
		print("No spawners.")
		return
	
	# spawning
	spawn_timer.start()
	spawning = true
	print("emmitting signal")
	wave_started.emit()
	
	

func _on_enemy_dead():
	# check list for any more enemies
	# if no more, wave is over
	var enemies = get_tree().get_nodes_in_group("enemies")
	if len(enemies) <= 0:
		all_enemies_dead.emit()


# Spawn enemy.
func _on_timer_timeout() -> void:
	if spawning == false:
		print("Not spawning. Call spawn_wave() instead.")
		return
	# Choose a random place
	var spawner: Node2D = spawners.pick_random()
	
	# Spawn enemy
	var current_enemy_type = spawnables[spawnidx]
	var enemy: Enemy = EnemyData.ENEMY_SCENES[current_enemy_type].instantiate()
	
	# Add it to scene
	# if something breaks check this
	var enemy_node = get_parent().get_node("Level").get_node("Enemies")
	enemy.global_position = spawner.global_position
	enemy.direction = (random.randi_range(0,1)-0.5)*2
	enemy_node.add_child(enemy)
	#enemy.velocity.y = enemy.JUMP_HEIGHT
	
	# If end of enemy list:
	spawnidx += 1
	if spawnidx > len(spawnables) - 1:
		spawning = false
		spawn_timer.stop()
		return
