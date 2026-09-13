class_name Shop extends Control

func _ready():
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	close()

func open():
	show()
	
func close():
	hide()
	
func _on_shop_opened() -> void:
	open()

func _on_shop_closed() -> void:
	close()
