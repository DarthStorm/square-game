extends Control

@onready var player:Player
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	process_mode = Node.PROCESS_MODE_ALWAYS
	connect_player.call_deferred()
	
func connect_player() -> void:
	player = get_tree().get_nodes_in_group("player")[0]

	player.player_death.connect(on_player_death)
	
func on_player_death() -> void:
	get_tree().paused = true
	show()
	
	get_parent().get_node("GameControls").hide()
	get_parent().get_node("WaveDisplay").get_node("NextWave").hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_again_pressed() -> void:
	if get_tree():
		get_tree().reload_current_scene.call_deferred()
		get_tree().paused = false
	else:
		print("tree cannot be acquired TwT")


func _on_back_to_menu_pressed() -> void:
	if get_tree():
		get_tree().paused = false
		get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")
	else:
		print("tree cannot be acquired TwT (menu)")
