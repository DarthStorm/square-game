extends TextureButton

@onready var pausebutton: TextureButton = $"../Pause"
@onready var exitbutton: TextureButton = $"../Exit"
@onready var shopbutton: ShopButton = $"../Shop"

func _on_ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	hide()

func _on_pressed() -> void:
	# switch to pause button
	hide()
	pausebutton.show()
	exitbutton.hide()
	shopbutton.hide()
	# when user presses play without closing shop
	shopbutton.shop_closed.emit()
	get_tree().paused = false
	accept_event()
