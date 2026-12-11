extends Button

@onready var wave_manager:WaveManager = get_tree().get_nodes_in_group("game")[0].get_node("WaveManager")



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	wave_manager.wave_started.connect(wave_start)
	wave_manager.all_enemies_dead.connect(all_enemies_dead)
	disabled = true

func wave_start():
	print("WAVE STARTED")
	disabled = true
	
func all_enemies_dead():
	disabled = false

func _on_pressed() -> void:
	wave_manager.advance_wave()
