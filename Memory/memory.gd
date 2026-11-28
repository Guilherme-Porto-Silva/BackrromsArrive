extends Node

var player: CharacterBody2D

var kian_found: bool

var mondial_found: bool

var powder_found: bool

var filter_found: bool

var player_hp: int



func reset () -> void:
	
	Memory.kian_found = false
	
	Memory.mondial_found = false
	
	Memory.powder_found = false
	
	Memory.filter_found = false
