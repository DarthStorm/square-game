extends TextureButton

@onready var playbutton: TextureButton = $"../Play"
@onready var exitbutton: TextureButton = $"../Exit"
@onready var shopbutton: TextureButton = $"../Shop"

func _on_ready() -> void:
	process_mode = Node.PROCESS_MODE_PAUSABLE

func _on_pressed() -> void:
	# switch to play button
	hide()
	playbutton.show()
	exitbutton.show()
	shopbutton.show()
	
	# pause...
	get_tree().paused = true
	
	# stop from clicking sword
	accept_event()
