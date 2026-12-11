extends Node

signal sword_level_changed # used in Sword

signal gun_level_changed # used in playerbullet

var sword_level:int = 1:
	set(value):
		sword_level = value
		sword_level_changed.emit(sword_level)
var gun_level:int = 1:
	set(value):
		gun_level = value
		gun_level_changed.emit(gun_level)
# weirdest syntax ever
# i see why people use braces (i now like them)
# not semicolons tho
# like why do they even exist—

var upgrades = {
	"sword_lvl_2" : func():
		sword_level = 2,
	"sword_lvl_3" : func():
		sword_level = 4
		print("hi"),
	"gun_lvl_2" : func():
		gun_level = 2
}

func call_upgrade(upgrade_string: String):
	var function = upgrades.get(upgrade_string)
	if function:
		function.call();
	else:
		print("Invalid upgrade string %s1: %s2" % [upgrade_string, get_script().get_path()])

func _ready() -> void:
	pass
