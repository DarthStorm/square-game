class_name Sword
extends Node2D

@onready var animplayer:AnimationPlayer = $AnimationPlayer
@onready var sprite:Sprite2D = $Sprite2D
@onready var hurtbox:Area2D = $Hurtbox
@onready var timer:Timer = $Timer

func to_sword_level_name(num:int):
	return "level_" + str(num) # if this is broken the level doesnt exist

var anim_time = 0.2

# lvl 1 = 20
# lvl 2 = 40
# lvl 3 = 60
# etc...
var sword_level = ShopUpgrades.sword_level

var sword_damage = ShopUpgrades.sword_level * 20

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = 0.2
	
	# on sword level changed:
	ShopUpgrades.sword_level_changed.connect(func(new_sword_level:int):
		sword_level = new_sword_level
		animplayer.play(to_sword_level_name(sword_level))
		sword_damage = sword_level * 20
		print(sword_damage)
	)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func swing(_delta:float,direction:float) -> void:
	hurtbox.monitorable = true
	hurtbox.monitoring = true
	if direction < 0:
		animplayer.play("swing_left")
	else:
		animplayer.play("swing_right")
	timer.start()



func _on_hurtbox_body_entered(enemy: Node2D) -> void:
	if enemy is Enemy:
		enemy.take_damage(sword_damage,global_position,true)


func _on_timer_timeout() -> void:
	hurtbox.monitorable = false
	hurtbox.monitoring = false
