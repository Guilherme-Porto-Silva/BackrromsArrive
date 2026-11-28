extends Node

var TREE



func _ready() -> void:

	TREE = get_tree()



func dropout(body: Node2D) -> void:
	
	if body.is_in_group("players"):
	
		body.fall()
		
		await get_tree().create_timer(1).timeout
		
		TREE.change_scene_to_file("res://Spaces/SpaceScenes/Menu/fall_game_over.tscn")
	
		Memory.reset()
