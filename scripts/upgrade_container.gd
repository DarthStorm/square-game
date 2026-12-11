@tool

class_name UpgradeContainer extends Control

static var placeholder_upgrade_icon:Texture2D = preload("res://assets/textures/player/sword_2.png")

# keeps track of upgrades and stuff

@onready var title_label: Label = $HBoxContainer/VBoxContainer/Title
@onready var description_label: Label = $HBoxContainer/VBoxContainer/Description
@onready var upgrade_icon: TextureRect = $HBoxContainer/TextureRect
@onready var buy_button: Button = $HBoxContainer/BuyButton

@export var title:String = "":
	set(value):
		title = value
		if is_node_ready() and Engine.is_editor_hint():
			title_label.text = value
@export_multiline("Description") var description: String = "":
	set(value):
		description = value
		if is_node_ready() and Engine.is_editor_hint():
			description_label.text = value
@export var cost: int = 0:
	set(value):
		cost = value
		if is_node_ready() and Engine.is_editor_hint():
			buy_button.text = str(value) + " "
# no need for tool function - not visible in editor
@export var upgrade_string = ""
@export var texture: Texture2D = placeholder_upgrade_icon:
	set(value):
		texture = value
		if is_node_ready() and Engine.is_editor_hint():
			upgrade_icon.texture = value

func _ready() -> void:
	title_label.text = title
	description_label.text = description
	upgrade_icon.texture = texture
	buy_button.text = str(cost) + " "

func _on_buy_button_pressed() -> void:
	var player:Player = get_tree().get_nodes_in_group("player")[0]
	if player.coins >= cost:
		player.coins -= cost
		ShopUpgrades.call_upgrade(upgrade_string)
		if not player.godmode:
			buy_button.disabled = true

func _on_buy_button_button_down() -> void:
	var player:Player = get_tree().get_nodes_in_group("player")[0]
	player.process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	if player.godmode:
		player.add_coins(cost)
	player.process_mode = Node.PROCESS_MODE_INHERIT
