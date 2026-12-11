extends Node
"""
Stores info about all enemies in the game.
Used by wave spawners and enemies.
"""

# this will bite me in the back later
signal enemy_died
signal enemy_spawned

enum Enemies {NORMAL,SHOOTER}

const ENEMY_SCENES: Dictionary[int, Resource] = {
	Enemies.NORMAL:preload("res://scenes/enemies/enemy.tscn"),
	Enemies.SHOOTER:preload("res://scenes/enemies/shooter.tscn")
}

const ENEMY_VALUES: Dictionary[int, int] = {
	Enemies.NORMAL: 1,
	Enemies.SHOOTER: 3,
}
