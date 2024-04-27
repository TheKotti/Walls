extends Node

# This stuff is added to Project Settings -> Autoload


var camera: Camera2D
var main_node: Node2D
var subviewport: SubViewport
var visible_player: CharacterBody2D
var temp_dungeon: Node2D

var dungeon_revealed = false
var has_pickaxe = false
var deleted_things: Array[String] = []

var last_room: Area2D:
	get:
		return last_room
	set(value):
		last_room = value
		camera.set_limits(value)
