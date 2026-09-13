class_name ShopButton
extends TextureButton

signal shop_opened
signal shop_closed

var shop_enabled:bool = false

func _on_ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	hide()

func _on_pressed() -> void:
	# enable shop
	if shop_enabled:
		shop_closed.emit()
		shop_enabled = false
	else:
		shop_opened.emit()
		shop_enabled = true
	accept_event()
