extends Control

@onready var wave_manager:WaveManager = get_tree().get_nodes_in_group("game")[0].get_node("WaveManager")

@onready var wave_label: Label = $WaveLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EnemyData.enemy_died.connect(update_label)
	EnemyData.enemy_spawned.connect(update_label)
	wave_manager.wave_started.connect(update_label)
	update_label()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_label() -> void:
	var enemy_count: int = len(get_tree().get_nodes_in_group("enemies"))
	var wave_number: int = wave_manager.current_wave
	
	wave_label.text = """Wave: {wave_number}
	Enemies Left: {enemy_count}""".format({
		"wave_number": str(wave_number), 
		"enemy_count": str(enemy_count)
		})
	
	
